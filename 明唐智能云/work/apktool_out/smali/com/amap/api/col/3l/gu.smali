.class public final Lcom/amap/api/col/3l/gu;
.super Ljava/lang/Object;
.source "RomIdentifier.java"


# static fields
.field private static volatile a:Lcom/amap/api/col/3l/gt;

.field private static b:Ljava/util/Properties;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    invoke-static {}, Lcom/amap/api/col/3l/gu;->b()Ljava/util/Properties;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3l/gu;->b:Ljava/util/Properties;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/amap/api/col/3l/gt;
    .locals 5

    .line 63
    sget-object v0, Lcom/amap/api/col/3l/gu;->a:Lcom/amap/api/col/3l/gt;

    if-nez v0, :cond_4

    .line 64
    const-class v0, Lcom/amap/api/col/3l/gu;

    monitor-enter v0

    .line 65
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/gu;->a:Lcom/amap/api/col/3l/gt;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_3

    .line 1086
    :try_start_1
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 1088
    invoke-static {v1}, Lcom/amap/api/col/3l/gu;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/gt;

    move-result-object v1

    const-string v2, ""

    .line 1089
    invoke-virtual {v1}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v1, 0xb

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 2041
    sget-object v3, Lcom/amap/api/col/3l/gt;->a:Lcom/amap/api/col/3l/gt;

    .line 2042
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lcom/amap/api/col/3l/gt;->b:Lcom/amap/api/col/3l/gt;

    .line 2043
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Lcom/amap/api/col/3l/gt;->c:Lcom/amap/api/col/3l/gt;

    .line 2044
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    sget-object v3, Lcom/amap/api/col/3l/gt;->d:Lcom/amap/api/col/3l/gt;

    .line 2045
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x4

    sget-object v3, Lcom/amap/api/col/3l/gt;->e:Lcom/amap/api/col/3l/gt;

    .line 2046
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x5

    sget-object v3, Lcom/amap/api/col/3l/gt;->f:Lcom/amap/api/col/3l/gt;

    .line 2047
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x6

    sget-object v3, Lcom/amap/api/col/3l/gt;->g:Lcom/amap/api/col/3l/gt;

    .line 2048
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x7

    sget-object v3, Lcom/amap/api/col/3l/gt;->i:Lcom/amap/api/col/3l/gt;

    .line 2049
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x8

    sget-object v3, Lcom/amap/api/col/3l/gt;->j:Lcom/amap/api/col/3l/gt;

    .line 2050
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x9

    sget-object v3, Lcom/amap/api/col/3l/gt;->k:Lcom/amap/api/col/3l/gt;

    .line 2051
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0xa

    sget-object v3, Lcom/amap/api/col/3l/gt;->l:Lcom/amap/api/col/3l/gt;

    .line 2052
    invoke-virtual {v3}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 2041
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1094
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1095
    invoke-static {v2}, Lcom/amap/api/col/3l/gu;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/gt;

    move-result-object v2

    const-string v3, ""

    .line 1096
    invoke-virtual {v2}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    move-object v1, v2

    goto :goto_0

    .line 1101
    :cond_2
    sget-object v1, Lcom/amap/api/col/3l/gt;->m:Lcom/amap/api/col/3l/gt;

    .line 67
    :goto_0
    sput-object v1, Lcom/amap/api/col/3l/gu;->a:Lcom/amap/api/col/3l/gt;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 69
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 72
    :cond_3
    :goto_1
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 74
    :cond_4
    :goto_2
    sget-object v0, Lcom/amap/api/col/3l/gu;->a:Lcom/amap/api/col/3l/gt;

    return-object v0
.end method

.method private static a(Ljava/lang/String;)Lcom/amap/api/col/3l/gt;
    .locals 1

    if-eqz p0, :cond_d

    .line 111
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_0

    .line 115
    :cond_0
    sget-object v0, Lcom/amap/api/col/3l/gt;->a:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 116
    sget-object p0, Lcom/amap/api/col/3l/gt;->a:Lcom/amap/api/col/3l/gt;

    .line 117
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 120
    :cond_1
    sget-object v0, Lcom/amap/api/col/3l/gt;->b:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 121
    sget-object p0, Lcom/amap/api/col/3l/gt;->b:Lcom/amap/api/col/3l/gt;

    .line 122
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->b(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 125
    :cond_2
    sget-object v0, Lcom/amap/api/col/3l/gt;->c:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 126
    sget-object p0, Lcom/amap/api/col/3l/gt;->c:Lcom/amap/api/col/3l/gt;

    .line 127
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->c(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 130
    :cond_3
    sget-object v0, Lcom/amap/api/col/3l/gt;->d:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 131
    sget-object p0, Lcom/amap/api/col/3l/gt;->d:Lcom/amap/api/col/3l/gt;

    .line 132
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->d(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 135
    :cond_4
    sget-object v0, Lcom/amap/api/col/3l/gt;->e:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 136
    sget-object p0, Lcom/amap/api/col/3l/gt;->e:Lcom/amap/api/col/3l/gt;

    .line 137
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->e(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 140
    :cond_5
    sget-object v0, Lcom/amap/api/col/3l/gt;->f:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 141
    sget-object p0, Lcom/amap/api/col/3l/gt;->f:Lcom/amap/api/col/3l/gt;

    .line 142
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->f(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 145
    :cond_6
    sget-object v0, Lcom/amap/api/col/3l/gt;->g:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 146
    sget-object p0, Lcom/amap/api/col/3l/gt;->g:Lcom/amap/api/col/3l/gt;

    .line 147
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->g(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 150
    :cond_7
    sget-object v0, Lcom/amap/api/col/3l/gt;->h:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 151
    sget-object p0, Lcom/amap/api/col/3l/gt;->h:Lcom/amap/api/col/3l/gt;

    .line 152
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->h(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 155
    :cond_8
    sget-object v0, Lcom/amap/api/col/3l/gt;->i:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 156
    sget-object p0, Lcom/amap/api/col/3l/gt;->i:Lcom/amap/api/col/3l/gt;

    .line 157
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->i(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 160
    :cond_9
    sget-object v0, Lcom/amap/api/col/3l/gt;->j:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 161
    sget-object p0, Lcom/amap/api/col/3l/gt;->j:Lcom/amap/api/col/3l/gt;

    .line 162
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->j(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 165
    :cond_a
    sget-object v0, Lcom/amap/api/col/3l/gt;->k:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 166
    sget-object p0, Lcom/amap/api/col/3l/gt;->k:Lcom/amap/api/col/3l/gt;

    .line 167
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->k(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 170
    :cond_b
    sget-object v0, Lcom/amap/api/col/3l/gt;->l:Lcom/amap/api/col/3l/gt;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/gt;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 171
    sget-object p0, Lcom/amap/api/col/3l/gt;->l:Lcom/amap/api/col/3l/gt;

    .line 172
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->l(Lcom/amap/api/col/3l/gt;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 177
    :cond_c
    sget-object p0, Lcom/amap/api/col/3l/gt;->m:Lcom/amap/api/col/3l/gt;

    return-object p0

    .line 112
    :cond_d
    :goto_0
    sget-object p0, Lcom/amap/api/col/3l/gt;->m:Lcom/amap/api/col/3l/gt;

    return-object p0
.end method

.method private static a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V
    .locals 1

    const-string v0, "([\\d.]+)[^\\d]*"

    .line 429
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 430
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 432
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 433
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/gt;->a(Ljava/lang/String;)V

    const-string v0, "\\."

    .line 434
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/gt;->a(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 436
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-void
.end method

.method private static a(Lcom/amap/api/col/3l/gt;)Z
    .locals 1

    const-string v0, "ro.miui.ui.version.name"

    .line 2466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "ro.build.version.incremental"

    .line 3466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 194
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 195
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 449
    sget-object v0, Lcom/amap/api/col/3l/gu;->b:Ljava/util/Properties;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 451
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 453
    invoke-static {p0}, Lcom/amap/api/col/3l/gu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    .line 456
    invoke-virtual {v0, v2, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b()Ljava/util/Properties;
    .locals 3

    .line 504
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 506
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const-string v2, "getprop"

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    .line 507
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 510
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method private static b(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.flyme.published"

    .line 4466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ro.meizu.setupwizard.flyme"

    .line 5466
    invoke-static {v1}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 214
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const-string v0, "ro.build.display.id"

    .line 6466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 218
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 219
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static c(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 479
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const-string v2, "getprop "

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    .line 480
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 p0, 0x400

    invoke-direct {v1, v2, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 481
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 482
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 489
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    return-object p0

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catch_1
    nop

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_0
    if-eqz v0, :cond_0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 494
    :catch_2
    :cond_0
    throw p0

    :catch_3
    move-object v1, v0

    :goto_1
    if-eqz v1, :cond_1

    .line 489
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :cond_1
    return-object v0
.end method

.method private static c(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.build.version.emui"

    .line 7466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 235
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 237
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 238
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static d(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.build.version.opporom"

    .line 8466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 254
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 256
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 257
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static e(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.vivo.os.build.display.id"

    .line 9466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 272
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 274
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 275
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static f(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.smartisan.version"

    .line 10466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 291
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 293
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 294
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static g(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.build.display.id"

    .line 11466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 310
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "amigo([\\d.]+)[a-zA-Z]*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 312
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 313
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static h(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.letv.release.version"

    .line 12466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 329
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 331
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 332
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static i(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.build.sense.version"

    .line 13466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 348
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 350
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 351
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static j(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "sys.lge.lgmdm_version"

    .line 14466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 368
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 370
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 371
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static k(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.com.google.clientidbase"

    .line 15466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android-google"

    .line 391
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ro.build.version.release"

    .line 16466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 394
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/gt;->a(I)V

    .line 395
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static l(Lcom/amap/api/col/3l/gt;)Z
    .locals 2

    const-string v0, "ro.build.nubia.rom.code"

    .line 17466
    invoke-static {v0}, Lcom/amap/api/col/3l/gu;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 411
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 413
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/gu;->a(Lcom/amap/api/col/3l/gt;Ljava/lang/String;)V

    .line 414
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/gt;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
