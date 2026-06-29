.class public Lcom/alipay/sdk/m/b0/d;
.super Lcom/alipay/sdk/m/b0/c;
.source "SourceFile"

# interfaces
.implements Lcom/alipay/sdk/m/b0/e$f;
.implements Lcom/alipay/sdk/m/b0/e$g;
.implements Lcom/alipay/sdk/m/b0/e$h;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alipay/sdk/m/b0/d$g;,
        Lcom/alipay/sdk/m/b0/d$f;,
        Lcom/alipay/sdk/m/b0/d$e;
    }
.end annotation


# static fields
.field public static final A:Ljava/lang/String; = "exit"

.field public static final B:Ljava/lang/String; = "action"

.field public static final C:Ljava/lang/String; = "pushWindow"

.field public static final D:Ljava/lang/String; = "h5JsFuncCallback"

.field public static final E:Ljava/lang/String; = "sdkInfo"

.field public static final F:Ljava/lang/String; = "canUseTaoLogin"

.field public static final G:Ljava/lang/String; = "taoLogin"

.field public static final H:Ljava/lang/String; = "h5LifeCycle"

.field public static final m:Ljava/lang/String; = "sdk_result_code:"

.field public static final n:Ljava/lang/String; = "alipayjsbridge://"

.field public static final o:Ljava/lang/String; = "onBack"

.field public static final p:Ljava/lang/String; = "setTitle"

.field public static final q:Ljava/lang/String; = "onRefresh"

.field public static final r:Ljava/lang/String; = "showBackButton"

.field public static final s:Ljava/lang/String; = "onExit"

.field public static final t:Ljava/lang/String; = "onLoadJs"

.field public static final u:Ljava/lang/String; = "callNativeFunc"

.field public static final v:Ljava/lang/String; = "back"

.field public static final w:Ljava/lang/String; = "title"

.field public static final x:Ljava/lang/String; = "refresh"

.field public static final y:Ljava/lang/String; = "backButton"

.field public static final z:Ljava/lang/String; = "refreshButton"


# instance fields
.field public e:Z

.field public f:Ljava/lang/String;

.field public g:Z

.field public final h:Lcom/alipay/sdk/m/w/a;

.field public i:Z

.field public j:Ljava/lang/String;

.field public k:Lcom/alipay/sdk/m/b0/e;

.field public l:Lcom/alipay/sdk/m/b0/f;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/alipay/sdk/m/w/a;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p3}, Lcom/alipay/sdk/m/b0/c;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 2
    iput-boolean p1, p0, Lcom/alipay/sdk/m/b0/d;->e:Z

    .line 3
    const-string p1, "GET"

    iput-object p1, p0, Lcom/alipay/sdk/m/b0/d;->f:Ljava/lang/String;

    const/4 p1, 0x0

    .line 4
    iput-boolean p1, p0, Lcom/alipay/sdk/m/b0/d;->g:Z

    const/4 p1, 0x0

    .line 15
    iput-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    .line 16
    new-instance p1, Lcom/alipay/sdk/m/b0/f;

    invoke-direct {p1}, Lcom/alipay/sdk/m/b0/f;-><init>()V

    iput-object p1, p0, Lcom/alipay/sdk/m/b0/d;->l:Lcom/alipay/sdk/m/b0/f;

    .line 20
    iput-object p2, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    .line 21
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->f()Z

    return-void
.end method

.method public static synthetic a(Lcom/alipay/sdk/m/b0/d;)Lcom/alipay/sdk/m/b0/e;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    return-object p0
.end method

.method public static synthetic a(Lcom/alipay/sdk/m/b0/d;Z)Z
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/alipay/sdk/m/b0/d;->g:Z

    return p1
.end method

.method public static synthetic b(Lcom/alipay/sdk/m/b0/d;)Lcom/alipay/sdk/m/w/a;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 2

    .line 30
    invoke-static {}, Lcom/alipay/sdk/m/r/b;->e()Lcom/alipay/sdk/m/r/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/alipay/sdk/m/r/b;->c()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 31
    invoke-static {}, Lcom/alipay/sdk/m/r/b;->e()Lcom/alipay/sdk/m/r/b;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/alipay/sdk/m/r/b;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 32
    invoke-static {p1}, Lcom/alipay/sdk/m/y/d;->a(Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "shouldInterceptRequest return not null, url="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "mspl"

    invoke-static {v0, p2}, Lcom/alipay/sdk/m/y/f;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public declared-synchronized a(Lcom/alipay/sdk/m/b0/e;)V
    .locals 0

    monitor-enter p0

    .line 298
    :try_start_0
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Lcom/alipay/sdk/m/b0/e;Ljava/lang/String;)V
    .locals 1

    monitor-enter p0

    .line 27
    :try_start_0
    const-string v0, "http"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 28
    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 29
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getTitle()Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 8
    :try_start_0
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->j()V

    .line 9
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->f:Ljava/lang/String;

    const-string v1, "POST"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 10
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/alipay/sdk/m/b0/e;->a(Ljava/lang/String;[B)V

    goto :goto_0

    .line 12
    :cond_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v0, p1}, Lcom/alipay/sdk/m/b0/e;->a(Ljava/lang/String;)V

    .line 14
    :goto_0
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getWebView()Landroid/webkit/WebView;

    move-result-object p1

    invoke-static {p1}, Lcom/alipay/sdk/m/b0/c;->a(Landroid/webkit/WebView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const-string v0, "h5LifeCycle|"

    monitor-enter p0

    .line 45
    :try_start_0
    iget-object v1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    monitor-exit p0

    return-void

    .line 50
    :cond_0
    :try_start_1
    invoke-static {p3}, Lcom/alipay/sdk/m/y/o;->h(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    .line 51
    new-instance v2, Lcom/alipay/sdk/m/b0/d$f;

    invoke-direct {v2, v1, p1, p2, p3}, Lcom/alipay/sdk/m/b0/d$f;-><init>(Lcom/alipay/sdk/m/b0/e;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 52
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 55
    :try_start_2
    iget-object v3, v2, Lcom/alipay/sdk/m/b0/d$f;->b:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x4

    const/4 v6, 0x1

    const/4 v7, 0x0

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string p2, "refreshButton"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 190
    const-string p2, "show"

    invoke-virtual {p3, p2, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    .line 191
    invoke-virtual {v1}, Lcom/alipay/sdk/m/b0/e;->getRefreshButton()Landroid/widget/ImageView;

    move-result-object p3

    if-eqz p2, :cond_1

    const/4 v5, 0x0

    :cond_1
    invoke-virtual {p3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_0

    .line 55
    :sswitch_1
    const-string p2, "sdkInfo"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 182
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 183
    const-string p3, "sdk_version"

    const-string v0, "15.8.38"

    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 184
    const-string p3, "app_name"

    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-virtual {v0}, Lcom/alipay/sdk/m/w/a;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 185
    const-string p3, "app_version"

    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-virtual {v0}, Lcom/alipay/sdk/m/w/a;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 186
    invoke-virtual {v2, p2}, Lcom/alipay/sdk/m/b0/d$f;->a(Lorg/json/JSONObject;)V

    goto/16 :goto_0

    .line 55
    :sswitch_2
    const-string p2, "h5LifeCycle"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 151
    const-string p2, "type"

    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 152
    iget-object p3, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v1, "biz"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, v1, p2}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 55
    :sswitch_3
    const-string p2, "backButton"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 192
    const-string p2, "show"

    invoke-virtual {p3, p2, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    .line 193
    invoke-virtual {v1}, Lcom/alipay/sdk/m/b0/e;->getBackButton()Landroid/widget/ImageView;

    move-result-object p3

    if-eqz p2, :cond_2

    const/4 v5, 0x0

    :cond_2
    invoke-virtual {p3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_0

    .line 55
    :sswitch_4
    const-string p2, "pushWindow"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 187
    const-string p2, "url"

    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 188
    const-string v0, "title"

    const-string v1, ""

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 189
    invoke-virtual {p0, p2, p3}, Lcom/alipay/sdk/m/b0/d;->b(Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_0

    .line 55
    :sswitch_5
    const-string p2, "refresh"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 197
    invoke-virtual {v1}, Lcom/alipay/sdk/m/b0/e;->getWebView()Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebView;->reload()V

    goto/16 :goto_0

    .line 55
    :sswitch_6
    const-string p2, "title"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 198
    const-string p2, "title"

    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 200
    invoke-virtual {v1}, Lcom/alipay/sdk/m/b0/e;->getTitle()Landroid/widget/TextView;

    move-result-object p2

    const-string v0, "title"

    const-string v1, ""

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 55
    :sswitch_7
    const-string p2, "exit"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 194
    const-string p2, "result"

    const/4 v0, 0x0

    invoke-virtual {p3, p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/alipay/sdk/m/l/b;->a(Ljava/lang/String;)V

    .line 195
    const-string p2, "success"

    invoke-virtual {p3, p2, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {p0, p2}, Lcom/alipay/sdk/m/b0/d;->a(Z)V

    goto/16 :goto_0

    .line 55
    :sswitch_8
    const-string p2, "back"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 196
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->i()V

    goto/16 :goto_0

    .line 55
    :sswitch_9
    const-string v0, "taoLogin"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 153
    invoke-virtual {v1}, Lcom/alipay/sdk/m/b0/e;->getUrl()Ljava/lang/String;

    move-result-object v0

    .line 154
    iget-object v1, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-static {v1, v0}, Lcom/alipay/sdk/m/y/o;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 155
    iget-object p2, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string p3, "biz"

    const-string v1, "jsUrlErr"

    invoke-static {p2, p3, v1, v0}, Lcom/alipay/sdk/m/m/a;->b(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 158
    :cond_3
    const-string v0, "random"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 159
    const-string v1, "options"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    .line 160
    const-string v1, "random"

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    if-nez p3, :cond_4

    goto/16 :goto_0

    .line 163
    :cond_4
    const-string v1, "url"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 164
    const-string v1, "action"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 165
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_5

    goto :goto_0

    .line 170
    :cond_5
    instance-of p3, p2, Landroid/app/Activity;

    if-eqz p3, :cond_7

    .line 171
    iget-object v3, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    move-object v4, p2

    check-cast v4, Landroid/app/Activity;

    new-instance v8, Lcom/alipay/sdk/m/b0/d$g;

    invoke-direct {v8, v2, v0}, Lcom/alipay/sdk/m/b0/d$g;-><init>(Lcom/alipay/sdk/m/b0/d$f;Ljava/lang/String;)V

    const/16 v5, 0x3f2

    invoke-static/range {v3 .. v8}, Lcom/alipay/sdk/m/l/d;->a(Lcom/alipay/sdk/m/w/a;Landroid/app/Activity;ILjava/lang/String;Ljava/lang/String;Lcom/alipay/sdk/m/l/d$a;)Z

    goto :goto_0

    .line 55
    :sswitch_a
    const-string p3, "canUseTaoLogin"

    invoke-virtual {v3, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_7

    .line 172
    invoke-virtual {v1}, Lcom/alipay/sdk/m/b0/e;->getUrl()Ljava/lang/String;

    move-result-object p3

    .line 173
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-static {v0, p3}, Lcom/alipay/sdk/m/y/o;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 174
    iget-object p2, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v0, "biz"

    const-string v1, "jsUrlErr"

    invoke-static {p2, v0, v1, p3}, Lcom/alipay/sdk/m/m/a;->b(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 177
    :cond_6
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    .line 178
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-static {v0, p2}, Lcom/alipay/sdk/m/l/d;->a(Lcom/alipay/sdk/m/w/a;Landroid/content/Context;)Z

    move-result p2

    .line 179
    const-string v0, "enabled"

    invoke-virtual {p3, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 180
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v1, "biz"

    const-string v3, "TbChk"

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, v1, v3, p2}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    invoke-virtual {v2, p3}, Lcom/alipay/sdk/m/b0/d$f;->a(Lorg/json/JSONObject;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p2, v0

    .line 297
    :try_start_3
    iget-object p3, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v0, "biz"

    const-string v1, "jInfoErr"

    invoke-static {p3, v0, v1, p2, p1}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_7
    :goto_0
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a677262 -> :sswitch_a
        -0x20ee4b19 -> :sswitch_9
        0x2e04e7 -> :sswitch_8
        0x2fb91e -> :sswitch_7
        0x6942258 -> :sswitch_6
        0x40b292db -> :sswitch_5
        0x65883baa -> :sswitch_4
        0x71a18ef9 -> :sswitch_3
        0x73c720fd -> :sswitch_2
        0x7417e808 -> :sswitch_1
        0x7938d5ed -> :sswitch_0
    .end sparse-switch
.end method

.method public declared-synchronized a(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    monitor-enter p0

    .line 3
    :try_start_0
    iput-object p2, p0, Lcom/alipay/sdk/m/b0/d;->f:Ljava/lang/String;

    .line 4
    iget-object p2, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p2}, Lcom/alipay/sdk/m/b0/e;->getTitle()Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    iput-boolean p3, p0, Lcom/alipay/sdk/m/b0/d;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized a(Z)V
    .locals 0

    monitor-enter p0

    .line 6
    :try_start_0
    invoke-static {p1}, Lcom/alipay/sdk/m/l/b;->a(Z)V

    .line 7
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Lcom/alipay/sdk/m/b0/e;ILjava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const-string p3, "onReceivedError:"

    monitor-enter p0

    const/4 v0, 0x1

    .line 35
    :try_start_0
    iput-boolean v0, p0, Lcom/alipay/sdk/m/b0/d;->i:Z

    .line 36
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "|"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "net"

    const-string p4, "webError"

    invoke-static {v0, p3, p4, p2}, Lcom/alipay/sdk/m/m/a;->b(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getRefreshButton()Landroid/widget/ImageView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return p2

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Lcom/alipay/sdk/m/b0/e;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)Z
    .locals 4

    const-string p1, "2-"

    monitor-enter p0

    .line 38
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    .line 43
    :cond_0
    :try_start_1
    iget-object v2, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "net"

    const-string v3, "SSLError"

    invoke-static {v2, p3, v3, p1}, Lcom/alipay/sdk/m/m/a;->b(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    new-instance p1, Lcom/alipay/sdk/m/b0/d$d;

    invoke-direct {p1, p0, v0, p2}, Lcom/alipay/sdk/m/b0/d$d;-><init>(Lcom/alipay/sdk/m/b0/d;Landroid/app/Activity;Landroid/webkit/SslErrorHandler;)V

    invoke-virtual {v0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public declared-synchronized a(Lcom/alipay/sdk/m/b0/e;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsPromptResult;)Z
    .locals 0

    monitor-enter p0

    .line 15
    :try_start_0
    const-string p1, "<head>"

    invoke-virtual {p3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 16
    const-string p1, "sdk_result_code:"

    invoke-virtual {p3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 17
    new-instance p1, Lcom/alipay/sdk/m/b0/d$a;

    invoke-direct {p1, p0}, Lcom/alipay/sdk/m/b0/d$a;-><init>(Lcom/alipay/sdk/m/b0/d;)V

    .line 23
    iget-object p2, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;

    invoke-virtual {p2, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 26
    :cond_0
    invoke-virtual {p5}, Landroid/webkit/JsPromptResult;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized b(Lcom/alipay/sdk/m/b0/e;)V
    .locals 1

    monitor-enter p0

    .line 104
    :try_start_0
    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->reload()V

    .line 105
    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getRefreshButton()Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized b(Ljava/lang/String;)V
    .locals 3

    const-string v0, "processJsBridge urlContent:"

    monitor-enter p0

    .line 83
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mspl"

    invoke-static {v1, v0}, Lcom/alipay/sdk/m/y/f;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-static {v0, p1}, Lcom/alipay/sdk/m/y/o;->b(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 86
    const-string v1, "callNativeFunc"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 87
    const-string p1, "func"

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v1, "cbId"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "data"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, p1, v1, v0}, Lcom/alipay/sdk/m/b0/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 88
    :cond_0
    const-string v1, "onBack"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 89
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->i()V

    goto/16 :goto_1

    .line 90
    :cond_1
    const-string v1, "setTitle"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 91
    const-string v1, "title"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 92
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getTitle()Landroid/widget/TextView;

    move-result-object p1

    const-string v1, "title"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 93
    :cond_2
    const-string v1, "onRefresh"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 94
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getWebView()Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->reload()V

    goto :goto_1

    .line 95
    :cond_3
    const-string v1, "showBackButton"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 96
    const-string v1, "bshow"

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 97
    const-string p1, "bshow"

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "true"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    .line 98
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v0}, Lcom/alipay/sdk/m/b0/e;->getBackButton()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    goto :goto_0

    :cond_4
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 99
    :cond_5
    const-string v1, "onExit"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 100
    const-string p1, "result"

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/alipay/sdk/m/l/b;->a(Ljava/lang/String;)V

    .line 101
    const-string p1, "bsucc"

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const-string v0, "true"

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/alipay/sdk/m/b0/d;->a(Z)V

    goto :goto_1

    .line 102
    :cond_6
    const-string v0, "onLoadJs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 103
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    const-string v0, "javascript:(function() {\n    if (window.AlipayJSBridge) {\n        return\n    }\n\n    function alipayjsbridgeFunc(url) {\n        var iframe = document.createElement(\"iframe\");\n        iframe.style.width = \"1px\";\n        iframe.style.height = \"1px\";\n        iframe.style.display = \"none\";\n        iframe.src = url;\n        document.body.appendChild(iframe);\n        setTimeout(function() {\n            document.body.removeChild(iframe)\n        }, 100)\n    }\n    window.alipayjsbridgeSetTitle = function(title) {\n        document.title = title;\n        alipayjsbridgeFunc(\"alipayjsbridge://setTitle?title=\" + encodeURIComponent(title))\n    };\n    window.alipayjsbridgeRefresh = function() {\n        alipayjsbridgeFunc(\"alipayjsbridge://onRefresh?\")\n    };\n    window.alipayjsbridgeBack = function() {\n        alipayjsbridgeFunc(\"alipayjsbridge://onBack?\")\n    };\n    window.alipayjsbridgeExit = function(bsucc) {\n        alipayjsbridgeFunc(\"alipayjsbridge://onExit?bsucc=\" + bsucc)\n    };\n    window.alipayjsbridgeShowBackButton = function(bshow) {\n        alipayjsbridgeFunc(\"alipayjsbridge://showBackButton?bshow=\" + bshow)\n    };\n    window.AlipayJSBridge = {\n        version: \"2.0\",\n        addListener: addListener,\n        hasListener: hasListener,\n        callListener: callListener,\n        callNativeFunc: callNativeFunc,\n        callBackFromNativeFunc: callBackFromNativeFunc\n    };\n    var uniqueId = 1;\n    var h5JsCallbackMap = {};\n\n    function iframeCall(paramStr) {\n        setTimeout(function() {\n        \tvar iframe = document.createElement(\"iframe\");\n        \tiframe.style.width = \"1px\";\n        \tiframe.style.height = \"1px\";\n        \tiframe.style.display = \"none\";\n        \tiframe.src = \"alipayjsbridge://callNativeFunc?\" + paramStr;\n        \tvar parent = document.body || document.documentElement;\n        \tparent.appendChild(iframe);\n        \tsetTimeout(function() {\n            \tparent.removeChild(iframe)\n        \t}, 0)\n        }, 0)\n    }\n\n    function callNativeFunc(nativeFuncName, data, h5JsCallback) {\n        var h5JsCallbackId = \"\";\n        if (h5JsCallback) {\n            h5JsCallbackId = \"cb_\" + (uniqueId++) + \"_\" + new Date().getTime();\n            h5JsCallbackMap[h5JsCallbackId] = h5JsCallback\n        }\n        var dataStr = \"\";\n        if (data) {\n            dataStr = encodeURIComponent(JSON.stringify(data))\n        }\n        var paramStr = \"func=\" + nativeFuncName + \"&cbId=\" + h5JsCallbackId + \"&data=\" + dataStr;\n        iframeCall(paramStr)\n    }\n\n    function callBackFromNativeFunc(h5JsCallbackId, data) {\n        var h5JsCallback = h5JsCallbackMap[h5JsCallbackId];\n        if (h5JsCallback) {\n            h5JsCallback(data);\n            delete h5JsCallbackMap[h5JsCallbackId]\n        }\n    }\n    var h5ListenerMap = {};\n\n    function addListener(jsFuncName, jsFunc) {\n        h5ListenerMap[jsFuncName] = jsFunc\n    }\n\n    function hasListener(jsFuncName) {\n        var jsFunc = h5ListenerMap[jsFuncName];\n        if (!jsFunc) {\n            return false\n        }\n        return true\n    }\n\n    function callListener(h5JsFuncName, data, nativeCallbackId) {\n        var responseCallback;\n        if (nativeCallbackId) {\n            responseCallback = function(responseData) {\n                var dataStr = \"\";\n                if (responseData) {\n                    dataStr = encodeURIComponent(JSON.stringify(responseData))\n                }\n                var paramStr = \"func=h5JsFuncCallback\" + \"&cbId=\" + nativeCallbackId + \"&data=\" + dataStr;\n                iframeCall(paramStr)\n            }\n        }\n        var h5JsFunc = h5ListenerMap[h5JsFuncName];\n        if (h5JsFunc) {\n            h5JsFunc(data, responseCallback)\n        } else if (h5JsFuncName == \"h5BackAction\") {\n            if (!window.alipayjsbridgeH5BackAction || !alipayjsbridgeH5BackAction()) {\n                var paramStr = \"func=back\";\n                iframeCall(paramStr)\n            }\n        } else {\n            console.log(\"AlipayJSBridge: no h5JsFunc \" + h5JsFuncName + data)\n        }\n    }\n    var event;\n    if (window.CustomEvent) {\n        event = new CustomEvent(\"alipayjsbridgeready\")\n    } else {\n        event = document.createEvent(\"Event\");\n        event.initEvent(\"alipayjsbridgeready\", true, true)\n    }\n    document.dispatchEvent(event);\n    setTimeout(excuteH5InitFuncs, 0);\n\n    function excuteH5InitFuncs() {\n        if (window.AlipayJSBridgeInitArray) {\n            var h5InitFuncs = window.AlipayJSBridgeInitArray;\n            delete window.AlipayJSBridgeInitArray;\n            for (var i = 0; i < h5InitFuncs.length; i++) {\n                try {\n                    h5InitFuncs[i](AlipayJSBridge)\n                } catch (e) {\n                    setTimeout(function() {\n                        throw e\n                    })\n                }\n            }\n        }\n    }\n})();\n"

    invoke-virtual {p1, v0}, Lcom/alipay/sdk/m/b0/e;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized b()Z
    .locals 5

    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    .line 7
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/c;->a()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 9
    iget-object v2, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    if-eqz v2, :cond_4

    .line 11
    invoke-virtual {v2}, Lcom/alipay/sdk/m/b0/e;->getWebView()Landroid/webkit/WebView;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 16
    :cond_1
    invoke-virtual {v2}, Lcom/alipay/sdk/m/b0/e;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 17
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->h()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 18
    sget-object v2, Lcom/alipay/sdk/m/l/c;->f:Lcom/alipay/sdk/m/l/c;

    invoke-virtual {v2}, Lcom/alipay/sdk/m/l/c;->b()I

    move-result v2

    invoke-static {v2}, Lcom/alipay/sdk/m/l/c;->a(I)Lcom/alipay/sdk/m/l/c;

    move-result-object v2

    .line 19
    invoke-virtual {v2}, Lcom/alipay/sdk/m/l/c;->b()I

    move-result v3

    invoke-virtual {v2}, Lcom/alipay/sdk/m/l/c;->a()Ljava/lang/String;

    move-result-object v2

    const-string v4, ""

    invoke-static {v3, v2, v4}, Lcom/alipay/sdk/m/l/b;->a(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/alipay/sdk/m/l/b;->a(Ljava/lang/String;)V

    .line 20
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 23
    :cond_2
    invoke-static {}, Lcom/alipay/sdk/m/l/b;->a()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/alipay/sdk/m/l/b;->a(Ljava/lang/String;)V

    .line 24
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    :goto_0
    monitor-exit p0

    return v1

    .line 25
    :cond_4
    :goto_1
    :try_start_2
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v1

    .line 44
    :cond_5
    :try_start_3
    iget-boolean v0, p0, Lcom/alipay/sdk/m/b0/d;->g:Z

    if-nez v0, :cond_6

    .line 45
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->e()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_6
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method

.method public declared-synchronized b(Lcom/alipay/sdk/m/b0/e;Ljava/lang/String;)Z
    .locals 4

    monitor-enter p0

    .line 80
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/alipay/sdk/m/y/o;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "biz"

    const-string v2, "h5ldd"

    invoke-static {v0, v1, v2, p2}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->g()V

    .line 82
    invoke-virtual {p1}, Lcom/alipay/sdk/m/b0/e;->getRefreshButton()Landroid/widget/ImageView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized b(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 14

    monitor-enter p0

    .line 46
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 48
    :try_start_1
    new-instance v2, Lcom/alipay/sdk/m/b0/e$e;

    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/c;->a()Z

    move-result v3

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/c;->a()Z

    move-result v5

    xor-int/2addr v5, v4

    invoke-direct {v2, v3, v5}, Lcom/alipay/sdk/m/b0/e$e;-><init>(ZZ)V

    .line 49
    new-instance v3, Lcom/alipay/sdk/m/b0/e;

    iget-object v5, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;

    iget-object v6, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-direct {v3, v5, v6, v2}, Lcom/alipay/sdk/m/b0/e;-><init>(Landroid/content/Context;Lcom/alipay/sdk/m/w/a;Lcom/alipay/sdk/m/b0/e$e;)V

    iput-object v3, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    .line 50
    invoke-virtual {v3, p0}, Lcom/alipay/sdk/m/b0/e;->setChromeProxy(Lcom/alipay/sdk/m/b0/e$f;)V

    .line 51
    iget-object v2, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v2, p0}, Lcom/alipay/sdk/m/b0/e;->setWebClientProxy(Lcom/alipay/sdk/m/b0/e$g;)V

    .line 52
    iget-object v2, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v2, p0}, Lcom/alipay/sdk/m/b0/e;->setWebEventProxy(Lcom/alipay/sdk/m/b0/e$h;)V

    .line 53
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 54
    iget-object v2, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v2}, Lcom/alipay/sdk/m/b0/e;->getTitle()Landroid/widget/TextView;

    move-result-object v2

    move-object/from16 v3, p2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    :cond_0
    :try_start_2
    iput-boolean v4, p0, Lcom/alipay/sdk/m/b0/d;->g:Z

    .line 62
    iget-object v2, p0, Lcom/alipay/sdk/m/b0/d;->l:Lcom/alipay/sdk/m/b0/f;

    invoke-virtual {v2, v0}, Lcom/alipay/sdk/m/b0/f;->a(Lcom/alipay/sdk/m/b0/e;)V

    .line 64
    new-instance v5, Landroid/view/animation/TranslateAnimation;

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v6, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-direct/range {v5 .. v13}, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V

    const-wide/16 v2, 0x190

    .line 67
    invoke-virtual {v5, v2, v3}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    .line 68
    invoke-virtual {v5, v1}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 69
    new-instance v1, Lcom/alipay/sdk/m/b0/d$c;

    invoke-direct {v1, p0, v0, p1}, Lcom/alipay/sdk/m/b0/d$c;-><init>(Lcom/alipay/sdk/m/b0/d;Lcom/alipay/sdk/m/b0/e;Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 78
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setAnimation(Landroid/view/animation/Animation;)V

    .line 79
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return v4

    :catchall_0
    monitor-exit p0

    return v1

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public declared-synchronized c()V
    .locals 1

    monitor-enter p0

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v0}, Lcom/alipay/sdk/m/b0/e;->b()V

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->l:Lcom/alipay/sdk/m/b0/f;

    invoke-virtual {v0}, Lcom/alipay/sdk/m/b0/f;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized c(Lcom/alipay/sdk/m/b0/e;Ljava/lang/String;)Z
    .locals 3

    monitor-enter p0

    .line 3
    :try_start_0
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/alipay/sdk/m/y/o;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "biz"

    const-string v2, "h5ld"

    invoke-static {p1, v1, v2, v0}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, ".apk"

    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 6
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized d()Z
    .locals 12

    monitor-enter p0

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->l:Lcom/alipay/sdk/m/b0/f;

    invoke-virtual {v0}, Lcom/alipay/sdk/m/b0/f;->b()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 4
    :cond_0
    iput-boolean v1, p0, Lcom/alipay/sdk/m/b0/d;->g:Z

    .line 5
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    .line 6
    iget-object v2, p0, Lcom/alipay/sdk/m/b0/d;->l:Lcom/alipay/sdk/m/b0/f;

    invoke-virtual {v2}, Lcom/alipay/sdk/m/b0/f;->c()Lcom/alipay/sdk/m/b0/e;

    move-result-object v2

    iput-object v2, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    .line 7
    new-instance v3, Landroid/view/animation/TranslateAnimation;

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v11}, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V

    const-wide/16 v4, 0x190

    .line 10
    invoke-virtual {v3, v4, v5}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 v2, 0x0

    .line 11
    invoke-virtual {v3, v2}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 12
    new-instance v2, Lcom/alipay/sdk/m/b0/d$b;

    invoke-direct {v2, p0, v0}, Lcom/alipay/sdk/m/b0/d$b;-><init>(Lcom/alipay/sdk/m/b0/d;Lcom/alipay/sdk/m/b0/e;)V

    invoke-virtual {v3, v2}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 19
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setAnimation(Landroid/view/animation/Animation;)V

    .line 20
    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 21
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized d(Lcom/alipay/sdk/m/b0/e;Ljava/lang/String;)Z
    .locals 3

    monitor-enter p0

    .line 22
    :try_start_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    monitor-exit p0

    return v0

    .line 26
    :cond_0
    :try_start_1
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v1, 0x1

    if-nez p1, :cond_1

    monitor-exit p0

    return v1

    .line 32
    :cond_1
    :try_start_2
    iget-object v2, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-static {v2, p2, p1}, Lcom/alipay/sdk/m/y/o;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Landroid/app/Activity;)Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v2, :cond_2

    monitor-exit p0

    return v1

    .line 36
    :cond_2
    :try_start_3
    const-string v2, "alipayjsbridge://"

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 p1, 0x11

    .line 37
    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/alipay/sdk/m/b0/d;->b(Ljava/lang/String;)V

    goto :goto_1

    .line 39
    :cond_3
    const-string v2, "sdklite://h5quit"

    invoke-static {p2, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 40
    invoke-virtual {p0, v0}, Lcom/alipay/sdk/m/b0/d;->a(Z)V

    goto :goto_1

    .line 41
    :cond_4
    const-string v0, "http://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "https://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_5

    goto :goto_0

    .line 45
    :cond_5
    :try_start_4
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 46
    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 47
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 48
    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 50
    :try_start_5
    iget-object p2, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v0, "biz"

    invoke-static {p2, v0, p1}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 51
    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p1, p2}, Lcom/alipay/sdk/m/b0/e;->a(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_1
    monitor-exit p0

    return v1

    :catchall_1
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p1
.end method

.method public final declared-synchronized e()V
    .locals 3

    monitor-enter p0

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;

    .line 2
    iget-object v1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_1

    .line 6
    :cond_0
    iget-boolean v2, p0, Lcom/alipay/sdk/m/b0/d;->e:Z

    if-eqz v2, :cond_1

    .line 7
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 9
    :cond_1
    const-string v0, "javascript:window.AlipayJSBridge.callListener(\'h5BackAction\');"

    invoke-virtual {v1, v0}, Lcom/alipay/sdk/m/b0/e;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :cond_2
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final declared-synchronized f()Z
    .locals 5

    monitor-enter p0

    .line 1
    :try_start_0
    new-instance v0, Lcom/alipay/sdk/m/b0/e$e;

    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/c;->a()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/c;->a()Z

    move-result v3

    xor-int/2addr v3, v2

    invoke-direct {v0, v1, v3}, Lcom/alipay/sdk/m/b0/e$e;-><init>(ZZ)V

    .line 2
    new-instance v1, Lcom/alipay/sdk/m/b0/e;

    iget-object v3, p0, Lcom/alipay/sdk/m/b0/c;->a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    invoke-direct {v1, v3, v4, v0}, Lcom/alipay/sdk/m/b0/e;-><init>(Landroid/content/Context;Lcom/alipay/sdk/m/w/a;Lcom/alipay/sdk/m/b0/e$e;)V

    iput-object v1, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    .line 3
    invoke-virtual {v1, p0}, Lcom/alipay/sdk/m/b0/e;->setChromeProxy(Lcom/alipay/sdk/m/b0/e$f;)V

    .line 4
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v0, p0}, Lcom/alipay/sdk/m/b0/e;->setWebClientProxy(Lcom/alipay/sdk/m/b0/e$g;)V

    .line 5
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v0, p0}, Lcom/alipay/sdk/m/b0/e;->setWebEventProxy(Lcom/alipay/sdk/m/b0/e$h;)V

    .line 6
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v2

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catch_0
    monitor-exit p0

    const/4 v0, 0x0

    return v0
.end method

.method public final g()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    if-eqz v0, :cond_2

    .line 3
    invoke-virtual {v0}, Lcom/alipay/sdk/m/b0/e;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    .line 4
    iget-object v1, p0, Lcom/alipay/sdk/m/b0/d;->j:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "javascript:(function() {\n    if (window.AlipayJSBridge) {\n        return\n    }\n\n    function alipayjsbridgeFunc(url) {\n        var iframe = document.createElement(\"iframe\");\n        iframe.style.width = \"1px\";\n        iframe.style.height = \"1px\";\n        iframe.style.display = \"none\";\n        iframe.src = url;\n        document.body.appendChild(iframe);\n        setTimeout(function() {\n            document.body.removeChild(iframe)\n        }, 100)\n    }\n    window.alipayjsbridgeSetTitle = function(title) {\n        document.title = title;\n        alipayjsbridgeFunc(\"alipayjsbridge://setTitle?title=\" + encodeURIComponent(title))\n    };\n    window.alipayjsbridgeRefresh = function() {\n        alipayjsbridgeFunc(\"alipayjsbridge://onRefresh?\")\n    };\n    window.alipayjsbridgeBack = function() {\n        alipayjsbridgeFunc(\"alipayjsbridge://onBack?\")\n    };\n    window.alipayjsbridgeExit = function(bsucc) {\n        alipayjsbridgeFunc(\"alipayjsbridge://onExit?bsucc=\" + bsucc)\n    };\n    window.alipayjsbridgeShowBackButton = function(bshow) {\n        alipayjsbridgeFunc(\"alipayjsbridge://showBackButton?bshow=\" + bshow)\n    };\n    window.AlipayJSBridge = {\n        version: \"2.0\",\n        addListener: addListener,\n        hasListener: hasListener,\n        callListener: callListener,\n        callNativeFunc: callNativeFunc,\n        callBackFromNativeFunc: callBackFromNativeFunc\n    };\n    var uniqueId = 1;\n    var h5JsCallbackMap = {};\n\n    function iframeCall(paramStr) {\n        setTimeout(function() {\n        \tvar iframe = document.createElement(\"iframe\");\n        \tiframe.style.width = \"1px\";\n        \tiframe.style.height = \"1px\";\n        \tiframe.style.display = \"none\";\n        \tiframe.src = \"alipayjsbridge://callNativeFunc?\" + paramStr;\n        \tvar parent = document.body || document.documentElement;\n        \tparent.appendChild(iframe);\n        \tsetTimeout(function() {\n            \tparent.removeChild(iframe)\n        \t}, 0)\n        }, 0)\n    }\n\n    function callNativeFunc(nativeFuncName, data, h5JsCallback) {\n        var h5JsCallbackId = \"\";\n        if (h5JsCallback) {\n            h5JsCallbackId = \"cb_\" + (uniqueId++) + \"_\" + new Date().getTime();\n            h5JsCallbackMap[h5JsCallbackId] = h5JsCallback\n        }\n        var dataStr = \"\";\n        if (data) {\n            dataStr = encodeURIComponent(JSON.stringify(data))\n        }\n        var paramStr = \"func=\" + nativeFuncName + \"&cbId=\" + h5JsCallbackId + \"&data=\" + dataStr;\n        iframeCall(paramStr)\n    }\n\n    function callBackFromNativeFunc(h5JsCallbackId, data) {\n        var h5JsCallback = h5JsCallbackMap[h5JsCallbackId];\n        if (h5JsCallback) {\n            h5JsCallback(data);\n            delete h5JsCallbackMap[h5JsCallbackId]\n        }\n    }\n    var h5ListenerMap = {};\n\n    function addListener(jsFuncName, jsFunc) {\n        h5ListenerMap[jsFuncName] = jsFunc\n    }\n\n    function hasListener(jsFuncName) {\n        var jsFunc = h5ListenerMap[jsFuncName];\n        if (!jsFunc) {\n            return false\n        }\n        return true\n    }\n\n    function callListener(h5JsFuncName, data, nativeCallbackId) {\n        var responseCallback;\n        if (nativeCallbackId) {\n            responseCallback = function(responseData) {\n                var dataStr = \"\";\n                if (responseData) {\n                    dataStr = encodeURIComponent(JSON.stringify(responseData))\n                }\n                var paramStr = \"func=h5JsFuncCallback\" + \"&cbId=\" + nativeCallbackId + \"&data=\" + dataStr;\n                iframeCall(paramStr)\n            }\n        }\n        var h5JsFunc = h5ListenerMap[h5JsFuncName];\n        if (h5JsFunc) {\n            h5JsFunc(data, responseCallback)\n        } else if (h5JsFuncName == \"h5BackAction\") {\n            if (!window.alipayjsbridgeH5BackAction || !alipayjsbridgeH5BackAction()) {\n                var paramStr = \"func=back\";\n                iframeCall(paramStr)\n            }\n        } else {\n            console.log(\"AlipayJSBridge: no h5JsFunc \" + h5JsFuncName + data)\n        }\n    }\n    var event;\n    if (window.CustomEvent) {\n        event = new CustomEvent(\"alipayjsbridgeready\")\n    } else {\n        event = document.createEvent(\"Event\");\n        event.initEvent(\"alipayjsbridgeready\", true, true)\n    }\n    document.dispatchEvent(event);\n    setTimeout(excuteH5InitFuncs, 0);\n\n    function excuteH5InitFuncs() {\n        if (window.AlipayJSBridgeInitArray) {\n            var h5InitFuncs = window.AlipayJSBridgeInitArray;\n            delete window.AlipayJSBridgeInitArray;\n            for (var i = 0; i < h5InitFuncs.length; i++) {\n                try {\n                    h5InitFuncs[i](AlipayJSBridge)\n                } catch (e) {\n                    setTimeout(function() {\n                        throw e\n                    })\n                }\n            }\n        }\n    }\n})();\n;window.AlipayJSBridge.callListener(\'h5PageFinished\');"

    if-eqz v1, :cond_0

    .line 5
    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    .line 7
    :cond_0
    iget-object v1, p0, Lcom/alipay/sdk/m/b0/d;->j:Ljava/lang/String;

    invoke-static {v1}, Lcom/alipay/sdk/m/y/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 8
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 9
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    invoke-virtual {v1, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 10
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "(function() {window.alipayjsbridgeCashierMainData="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";})();"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 11
    invoke-virtual {v0, v1, v3}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    .line 13
    :cond_1
    iget-object v1, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v3, "injectJsApi"

    const-string v4, "escapeCashierBizDataError"

    const-string v5, "biz"

    invoke-static {v1, v5, v3, v4}, Lcom/alipay/sdk/m/m/a;->b(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :goto_0
    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public h()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/alipay/sdk/m/b0/d;->i:Z

    return v0
.end method

.method public final declared-synchronized i()V
    .locals 2

    monitor-enter p0

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->k:Lcom/alipay/sdk/m/b0/e;

    invoke-virtual {v0}, Lcom/alipay/sdk/m/b0/e;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->l:Lcom/alipay/sdk/m/b0/f;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/alipay/sdk/m/b0/f;->b()Z

    move-result v0

    if-nez v0, :cond_1

    .line 6
    invoke-virtual {p0}, Lcom/alipay/sdk/m/b0/d;->d()Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 8
    invoke-virtual {p0, v0}, Lcom/alipay/sdk/m/b0/d;->a(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final j()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v1, "webViewLoadStart"

    const-string v2, "biz"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-static {}, Lcom/alipay/sdk/m/o/b;->i()Lcom/alipay/sdk/m/o/b;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/alipay/sdk/m/o/b;->f(Lcom/alipay/sdk/m/w/a;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v1, "webLoad|onlineUrl"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 4
    :cond_0
    invoke-static {}, Lcom/alipay/sdk/m/r/b;->e()Lcom/alipay/sdk/m/r/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alipay/sdk/m/r/b;->c()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "webLoad|local|"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/alipay/sdk/m/r/b;->e()Lcom/alipay/sdk/m/r/b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/alipay/sdk/m/r/b;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 7
    :cond_1
    iget-object v0, p0, Lcom/alipay/sdk/m/b0/d;->h:Lcom/alipay/sdk/m/w/a;

    const-string v1, "webLoad|localUrl"

    invoke-static {v0, v2, v1}, Lcom/alipay/sdk/m/m/a;->a(Lcom/alipay/sdk/m/w/a;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    monitor-enter p0

    .line 1
    :try_start_0
    iget-boolean v0, p0, Lcom/alipay/sdk/m/b0/d;->g:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setCashierBizData(Ljava/lang/String;)V
    .locals 0

    monitor-enter p0

    .line 1
    :try_start_0
    iput-object p1, p0, Lcom/alipay/sdk/m/b0/d;->j:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
