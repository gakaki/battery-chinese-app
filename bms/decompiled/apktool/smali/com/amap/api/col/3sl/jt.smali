.class public final Lcom/amap/api/col/3sl/jt;
.super Ljava/lang/Object;
.source "RomIdentifier.java"


# static fields
.field private static volatile a:Lcom/amap/api/col/3sl/js;

.field private static b:Ljava/util/Properties;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/js;
    .locals 5

    sget-object v0, Lcom/amap/api/col/3sl/jt;->a:Lcom/amap/api/col/3sl/js;

    if-nez v0, :cond_4

    const-class v0, Lcom/amap/api/col/3sl/jt;

    .line 65
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/jt;->a:Lcom/amap/api/col/3sl/js;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_3

    .line 1087
    :try_start_1
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 1089
    invoke-static {v1}, Lcom/amap/api/col/3sl/jt;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/js;

    move-result-object v1

    const-string v2, ""

    .line 1090
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v1, 0xb

    new-array v1, v1, [Ljava/lang/String;

    .line 2042
    sget-object v2, Lcom/amap/api/col/3sl/js;->a:Lcom/amap/api/col/3sl/js;

    .line 2043
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->b:Lcom/amap/api/col/3sl/js;

    .line 2044
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->c:Lcom/amap/api/col/3sl/js;

    .line 2045
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->d:Lcom/amap/api/col/3sl/js;

    .line 2046
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->e:Lcom/amap/api/col/3sl/js;

    .line 2047
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->f:Lcom/amap/api/col/3sl/js;

    .line 2048
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->g:Lcom/amap/api/col/3sl/js;

    .line 2049
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->i:Lcom/amap/api/col/3sl/js;

    .line 2050
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x7

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->j:Lcom/amap/api/col/3sl/js;

    .line 2051
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->k:Lcom/amap/api/col/3sl/js;

    .line 2052
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x9

    aput-object v2, v1, v3

    sget-object v2, Lcom/amap/api/col/3sl/js;->l:Lcom/amap/api/col/3sl/js;

    .line 2053
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xa

    aput-object v2, v1, v3

    .line 2042
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1095
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1096
    invoke-static {v2}, Lcom/amap/api/col/3sl/jt;->a(Ljava/lang/String;)Lcom/amap/api/col/3sl/js;

    move-result-object v2

    const-string v3, ""

    .line 1097
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    move-object v1, v2

    goto :goto_0

    .line 1102
    :cond_2
    sget-object v1, Lcom/amap/api/col/3sl/js;->m:Lcom/amap/api/col/3sl/js;

    :goto_0
    sput-object v1, Lcom/amap/api/col/3sl/jt;->a:Lcom/amap/api/col/3sl/js;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 70
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 73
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

    :cond_4
    :goto_2
    sget-object v0, Lcom/amap/api/col/3sl/jt;->a:Lcom/amap/api/col/3sl/js;

    return-object v0
.end method

.method private static a(Ljava/lang/String;)Lcom/amap/api/col/3sl/js;
    .locals 1

    if-eqz p0, :cond_d

    .line 112
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_0

    goto/16 :goto_0

    .line 116
    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/js;->a:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 117
    sget-object p0, Lcom/amap/api/col/3sl/js;->a:Lcom/amap/api/col/3sl/js;

    .line 118
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 121
    :cond_1
    sget-object v0, Lcom/amap/api/col/3sl/js;->b:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 122
    sget-object p0, Lcom/amap/api/col/3sl/js;->b:Lcom/amap/api/col/3sl/js;

    .line 123
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->b(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 126
    :cond_2
    sget-object v0, Lcom/amap/api/col/3sl/js;->c:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 127
    sget-object p0, Lcom/amap/api/col/3sl/js;->c:Lcom/amap/api/col/3sl/js;

    .line 128
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->c(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 131
    :cond_3
    sget-object v0, Lcom/amap/api/col/3sl/js;->d:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 132
    sget-object p0, Lcom/amap/api/col/3sl/js;->d:Lcom/amap/api/col/3sl/js;

    .line 133
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->d(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 136
    :cond_4
    sget-object v0, Lcom/amap/api/col/3sl/js;->e:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 137
    sget-object p0, Lcom/amap/api/col/3sl/js;->e:Lcom/amap/api/col/3sl/js;

    .line 138
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->e(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 141
    :cond_5
    sget-object v0, Lcom/amap/api/col/3sl/js;->f:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 142
    sget-object p0, Lcom/amap/api/col/3sl/js;->f:Lcom/amap/api/col/3sl/js;

    .line 143
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->f(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 146
    :cond_6
    sget-object v0, Lcom/amap/api/col/3sl/js;->g:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 147
    sget-object p0, Lcom/amap/api/col/3sl/js;->g:Lcom/amap/api/col/3sl/js;

    .line 148
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->g(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 151
    :cond_7
    sget-object v0, Lcom/amap/api/col/3sl/js;->h:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 152
    sget-object p0, Lcom/amap/api/col/3sl/js;->h:Lcom/amap/api/col/3sl/js;

    .line 153
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->h(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 156
    :cond_8
    sget-object v0, Lcom/amap/api/col/3sl/js;->i:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 157
    sget-object p0, Lcom/amap/api/col/3sl/js;->i:Lcom/amap/api/col/3sl/js;

    .line 158
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->i(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 161
    :cond_9
    sget-object v0, Lcom/amap/api/col/3sl/js;->j:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 162
    sget-object p0, Lcom/amap/api/col/3sl/js;->j:Lcom/amap/api/col/3sl/js;

    .line 163
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->j(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 166
    :cond_a
    sget-object v0, Lcom/amap/api/col/3sl/js;->k:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 167
    sget-object p0, Lcom/amap/api/col/3sl/js;->k:Lcom/amap/api/col/3sl/js;

    .line 168
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->k(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 171
    :cond_b
    sget-object v0, Lcom/amap/api/col/3sl/js;->l:Lcom/amap/api/col/3sl/js;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/js;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 172
    sget-object p0, Lcom/amap/api/col/3sl/js;->l:Lcom/amap/api/col/3sl/js;

    .line 173
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->l(Lcom/amap/api/col/3sl/js;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p0

    .line 178
    :cond_c
    sget-object p0, Lcom/amap/api/col/3sl/js;->m:Lcom/amap/api/col/3sl/js;

    return-object p0

    .line 113
    :cond_d
    :goto_0
    sget-object p0, Lcom/amap/api/col/3sl/js;->m:Lcom/amap/api/col/3sl/js;

    return-object p0
.end method

.method private static a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V
    .locals 1

    const-string v0, "([\\d.]+)[^\\d]*"

    .line 430
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 431
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 433
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 434
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/js;->a(Ljava/lang/String;)V

    const-string v0, "\\."

    .line 435
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/js;->a(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 437
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-void
.end method

.method private static a(Lcom/amap/api/col/3sl/js;)Z
    .locals 1

    const-string v0, "ro.miui.ui.version.name"

    .line 2470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 191
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "ro.build.version.incremental"

    .line 3470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 195
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    sget-object v0, Lcom/amap/api/col/3sl/jt;->b:Ljava/util/Properties;

    const-string v1, "]"

    const-string v2, "["

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 452
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 455
    :cond_0
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 457
    invoke-static {p0}, Lcom/amap/api/col/3sl/jt;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, ""

    .line 460
    invoke-virtual {v3, v2, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1, p0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.flyme.published"

    .line 4470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ro.meizu.setupwizard.flyme"

    .line 5470
    invoke-static {v1}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 215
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

    .line 6470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 219
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 220
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method private static c(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 483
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

    .line 484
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

    .line 485
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 486
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 493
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

    .line 498
    :catch_2
    :cond_0
    throw p0

    :catch_3
    nop

    move-object v1, v0

    :goto_1
    if-eqz v1, :cond_1

    .line 493
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :cond_1
    return-object v0
.end method

.method private static c(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.build.version.emui"

    .line 7470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 236
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 238
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 239
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static d(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.build.version.opporom"

    .line 8470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 255
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 257
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 258
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static e(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.vivo.os.build.display.id"

    .line 9470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 273
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 275
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 276
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static f(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.smartisan.version"

    .line 10470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 292
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 294
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 295
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static g(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.build.display.id"

    .line 11470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 311
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "amigo([\\d.]+)[a-zA-Z]*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 313
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 314
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static h(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.letv.release.version"

    .line 12470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 330
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 332
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 333
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static i(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.build.sense.version"

    .line 13470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 349
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 351
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 352
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static j(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "sys.lge.lgmdm_version"

    .line 14470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 369
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 371
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 372
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static k(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.com.google.clientidbase"

    .line 15470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android-google"

    .line 392
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ro.build.version.release"

    .line 16470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 395
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/js;->a(I)V

    .line 396
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static l(Lcom/amap/api/col/3sl/js;)Z
    .locals 2

    const-string v0, "ro.build.nubia.rom.code"

    .line 17470
    invoke-static {v0}, Lcom/amap/api/col/3sl/jt;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 412
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 414
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/jt;->a(Lcom/amap/api/col/3sl/js;Ljava/lang/String;)V

    .line 415
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/js;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
