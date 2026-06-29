.class public final Lcom/amap/api/col/3sl/jh;
.super Ljava/lang/Object;
.source "SPConfigUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/jh$b;,
        Lcom/amap/api/col/3sl/jh$a;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3sl/it;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3sl/it;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/jh;->a:Lcom/amap/api/col/3sl/it;

    return-void
.end method

.method public static a(Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/jh;
    .locals 3

    if-eqz p0, :cond_2

    .line 42
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 46
    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/jh$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 47
    sget-object v0, Lcom/amap/api/col/3sl/jh$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/3sl/jh;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3sl/jh;-><init>(Lcom/amap/api/col/3sl/it;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    :cond_1
    sget-object v0, Lcom/amap/api/col/3sl/jh$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3sl/jh;

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "C7ADB20F22F238708BA5EE26D0401DB9"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3sl/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ik"

    .line 145
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 147
    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/jh;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-eqz p0, :cond_1

    .line 175
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 178
    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 179
    invoke-interface {p0, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 182
    invoke-static {p0}, Lcom/amap/api/col/3sl/iu;->d(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/if;->b([B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p3, :cond_1

    .line 128
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 132
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "C7ADB20F22F238708BA5EE26D0401DB9"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3sl/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ik"

    .line 133
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 135
    invoke-static {p0, p1, p2, p3}, Lcom/amap/api/col/3sl/jh;->c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_2

    .line 153
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 162
    :cond_1
    invoke-static {p3}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object p3

    invoke-static {p3}, Lcom/amap/api/col/3sl/if;->a([B)[B

    move-result-object p3

    invoke-static {p3}, Lcom/amap/api/col/3sl/iu;->g([B)Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x0

    .line 164
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 165
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 166
    invoke-interface {p0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 167
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/jh;->a:Lcom/amap/api/col/3sl/it;

    if-eqz v1, :cond_3

    .line 66
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/jh;->a:Lcom/amap/api/col/3sl/it;

    .line 70
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, p4}, Lcom/amap/api/col/3sl/jh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 71
    invoke-static {p1}, Lcom/amap/api/col/3sl/jh$b;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 73
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p4

    if-nez p4, :cond_1

    const-string p1, ""

    return-object p1

    :cond_1
    const/4 p4, 0x0

    .line 77
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p4, v1, :cond_3

    .line 78
    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/jh$b;

    .line 80
    invoke-virtual {v1, p2, p3}, Lcom/amap/api/col/3sl/jh$b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 81
    invoke-static {v1}, Lcom/amap/api/col/3sl/jh$b;->a(Lcom/amap/api/col/3sl/jh$b;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/jh;->a:Lcom/amap/api/col/3sl/it;

    if-eqz v0, :cond_3

    .line 96
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/jh;->a:Lcom/amap/api/col/3sl/it;

    .line 100
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p4}, Lcom/amap/api/col/3sl/jh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-static {v0}, Lcom/amap/api/col/3sl/jh$b;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 103
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 104
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/jh$b;

    .line 107
    invoke-virtual {v2, p2, p3}, Lcom/amap/api/col/3sl/jh$b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 108
    invoke-static {v2, p5}, Lcom/amap/api/col/3sl/jh$b;->a(Lcom/amap/api/col/3sl/jh$b;Ljava/lang/String;)Ljava/lang/String;

    iget-object p2, p0, Lcom/amap/api/col/3sl/jh;->a:Lcom/amap/api/col/3sl/it;

    .line 109
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0}, Lcom/amap/api/col/3sl/jh$b;->a(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p3

    invoke-virtual {p3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p4, p3}, Lcom/amap/api/col/3sl/jh;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 115
    :cond_2
    new-instance v1, Lcom/amap/api/col/3sl/jh$b;

    invoke-direct {v1, p2, p3, p5}, Lcom/amap/api/col/3sl/jh$b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/amap/api/col/3sl/jh;->a:Lcom/amap/api/col/3sl/it;

    .line 116
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0}, Lcom/amap/api/col/3sl/jh$b;->a(Ljava/util/List;)Lorg/json/JSONArray;

    move-result-object p3

    invoke-virtual {p3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p2, p4, p3}, Lcom/amap/api/col/3sl/jh;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method
