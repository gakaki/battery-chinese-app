.class final Lcom/amap/api/col/3l/ik$a;
.super Lcom/amap/api/col/3l/je;
.source "OfflineLocManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/ik;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private a:I

.field private b:Landroid/content/Context;

.field private c:Lcom/amap/api/col/3l/ij;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 113
    invoke-direct {p0}, Lcom/amap/api/col/3l/je;-><init>()V

    .line 114
    iput-object p1, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    .line 115
    iput p2, p0, Lcom/amap/api/col/3l/ik$a;->a:I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3l/ij;)V
    .locals 1

    const/4 v0, 0x1

    .line 119
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3l/ik$a;-><init>(Landroid/content/Context;I)V

    .line 120
    iput-object p2, p0, Lcom/amap/api/col/3l/ik$a;->c:Lcom/amap/api/col/3l/ij;

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 13

    .line 182
    iget v0, p0, Lcom/amap/api/col/3l/ik$a;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1126
    :try_start_0
    const-class v0, Lcom/amap/api/col/3l/ik;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1128
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    .line 1130
    invoke-static {}, Lcom/amap/api/col/3l/ik;->a()Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3l/in;->a(Ljava/lang/ref/WeakReference;)Lcom/amap/api/col/3l/ig;

    move-result-object v2

    .line 1131
    iget-object v3, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    sget-object v5, Lcom/amap/api/col/3l/gw;->i:Ljava/lang/String;

    sget v6, Lcom/amap/api/col/3l/ik;->a:I

    const/high16 v7, 0x200000

    const-string v8, "6"

    move-object v4, v2

    invoke-static/range {v3 .. v8}, Lcom/amap/api/col/3l/in;->a(Landroid/content/Context;Lcom/amap/api/col/3l/ig;Ljava/lang/String;IILjava/lang/String;)V

    .line 1132
    iget-object v3, v2, Lcom/amap/api/col/3l/ig;->e:Lcom/amap/api/col/3l/hp;

    if-nez v3, :cond_0

    .line 1133
    new-instance v3, Lcom/amap/api/col/3l/ho;

    new-instance v4, Lcom/amap/api/col/3l/hq;

    new-instance v5, Lcom/amap/api/col/3l/hr;

    new-instance v6, Lcom/amap/api/col/3l/hq;

    invoke-direct {v6}, Lcom/amap/api/col/3l/hq;-><init>()V

    invoke-direct {v5, v6}, Lcom/amap/api/col/3l/hr;-><init>(Lcom/amap/api/col/3l/hp;)V

    invoke-direct {v4, v5}, Lcom/amap/api/col/3l/hq;-><init>(Lcom/amap/api/col/3l/hp;)V

    invoke-direct {v3, v4}, Lcom/amap/api/col/3l/ho;-><init>(Lcom/amap/api/col/3l/hp;)V

    iput-object v3, v2, Lcom/amap/api/col/3l/ig;->e:Lcom/amap/api/col/3l/hp;

    .line 1136
    :cond_0
    iget-object v3, p0, Lcom/amap/api/col/3l/ik$a;->c:Lcom/amap/api/col/3l/ij;

    invoke-virtual {v3}, Lcom/amap/api/col/3l/ij;->a()[B

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/amap/api/col/3l/ih;->a(Ljava/lang/String;[BLcom/amap/api/col/3l/ig;)V

    .line 1137
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    const-string v1, "ofm"

    const-string v2, "aple"

    .line 1139
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v2, 0x2

    if-ne v0, v2, :cond_4

    .line 1146
    :try_start_3
    invoke-static {}, Lcom/amap/api/col/3l/ik;->a()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/in;->a(Ljava/lang/ref/WeakReference;)Lcom/amap/api/col/3l/ig;

    move-result-object v0

    .line 1147
    iget-object v3, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    sget-object v5, Lcom/amap/api/col/3l/gw;->i:Ljava/lang/String;

    sget v6, Lcom/amap/api/col/3l/ik;->a:I

    const/high16 v7, 0x200000

    const-string v8, "6"

    move-object v4, v0

    invoke-static/range {v3 .. v8}, Lcom/amap/api/col/3l/in;->a(Landroid/content/Context;Lcom/amap/api/col/3l/ig;Ljava/lang/String;IILjava/lang/String;)V

    const v3, 0xdbba00

    .line 1148
    iput v3, v0, Lcom/amap/api/col/3l/ig;->h:I

    .line 1149
    iget-object v3, v0, Lcom/amap/api/col/3l/ig;->g:Lcom/amap/api/col/3l/iu;

    if-nez v3, :cond_2

    .line 1150
    new-instance v7, Lcom/amap/api/col/3l/ho;

    new-instance v3, Lcom/amap/api/col/3l/hq;

    new-instance v4, Lcom/amap/api/col/3l/hr;

    invoke-direct {v4}, Lcom/amap/api/col/3l/hr;-><init>()V

    invoke-direct {v3, v4}, Lcom/amap/api/col/3l/hq;-><init>(Lcom/amap/api/col/3l/hp;)V

    invoke-direct {v7, v3}, Lcom/amap/api/col/3l/ho;-><init>(Lcom/amap/api/col/3l/hp;)V

    .line 1152
    new-instance v3, Lcom/amap/api/col/3l/ir;

    new-instance v10, Lcom/amap/api/col/3l/iq;

    iget-object v5, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    new-instance v6, Lcom/amap/api/col/3l/iv;

    invoke-direct {v6}, Lcom/amap/api/col/3l/iv;-><init>()V

    new-instance v8, Ljava/lang/String;

    .line 1154
    invoke-static {}, Lcom/amap/api/col/3l/gj;->a()[B

    move-result-object v4

    invoke-direct {v8, v4}, Ljava/lang/String;-><init>([B)V

    const/16 v4, 0x10

    new-array v9, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v11, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    .line 1155
    invoke-static {v11}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v9, v4

    invoke-static {}, Lcom/amap/api/col/3l/fm;->k()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v9, v1

    .line 1156
    invoke-static {}, Lcom/amap/api/col/3l/fm;->h()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v9, v2

    const/4 v1, 0x3

    iget-object v2, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    .line 1157
    invoke-static {v2}, Lcom/amap/api/col/3l/fm;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/4 v1, 0x4

    invoke-static {}, Lcom/amap/api/col/3l/fm;->a()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/4 v1, 0x5

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    aput-object v2, v9, v1

    const/4 v1, 0x6

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    aput-object v2, v9, v1

    const/4 v1, 0x7

    .line 1159
    invoke-static {}, Lcom/amap/api/col/3l/fm;->n()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/16 v1, 0x8

    iget-object v2, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3l/fj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/16 v1, 0x9

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    aput-object v2, v9, v1

    const/16 v1, 0xa

    iget-object v2, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    .line 1160
    invoke-static {v2}, Lcom/amap/api/col/3l/fj;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/16 v1, 0xb

    iget-object v2, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    .line 1161
    invoke-static {v2}, Lcom/amap/api/col/3l/fj;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/16 v1, 0xc

    iget-object v2, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3l/fm;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/16 v1, 0xd

    iget-object v2, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    .line 1162
    invoke-static {v2}, Lcom/amap/api/col/3l/fm;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/16 v1, 0xe

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    const/16 v1, 0xf

    iget-object v2, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    .line 1163
    invoke-static {v2}, Lcom/amap/api/col/3l/ga;->a(Landroid/content/Context;)Lcom/amap/api/col/3l/ga;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/col/3l/ga;->a()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v9, v1

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/amap/api/col/3l/iq;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/iu;Lcom/amap/api/col/3l/hp;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {v3, v10}, Lcom/amap/api/col/3l/ir;-><init>(Lcom/amap/api/col/3l/iu;)V

    iput-object v3, v0, Lcom/amap/api/col/3l/ig;->g:Lcom/amap/api/col/3l/iu;

    .line 1165
    :cond_2
    iget-object v1, v0, Lcom/amap/api/col/3l/ig;->i:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "fKey"

    .line 1166
    iput-object v1, v0, Lcom/amap/api/col/3l/ig;->i:Ljava/lang/String;

    .line 1169
    :cond_3
    new-instance v1, Lcom/amap/api/col/3l/iz;

    iget-object v2, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    iget v3, v0, Lcom/amap/api/col/3l/ig;->h:I

    iget-object v4, v0, Lcom/amap/api/col/3l/ig;->i:Ljava/lang/String;

    new-instance v12, Lcom/amap/api/col/3l/ix;

    iget-object v6, p0, Lcom/amap/api/col/3l/ik$a;->b:Landroid/content/Context;

    sget-boolean v7, Lcom/amap/api/col/3l/ik;->b:Z

    .line 1171
    invoke-static {}, Lcom/amap/api/col/3l/ik;->b()I

    move-result v5

    mul-int/lit16 v8, v5, 0x400

    sget v5, Lcom/amap/api/col/3l/ik;->c:I

    mul-int/lit16 v9, v5, 0x400

    const-string v10, "offLocKey"

    sget v5, Lcom/amap/api/col/3l/ik;->d:I

    mul-int/lit16 v11, v5, 0x400

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lcom/amap/api/col/3l/ix;-><init>(Landroid/content/Context;ZIILjava/lang/String;I)V

    invoke-direct {v1, v2, v3, v4, v12}, Lcom/amap/api/col/3l/iz;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/amap/api/col/3l/ja;)V

    iput-object v1, v0, Lcom/amap/api/col/3l/ig;->f:Lcom/amap/api/col/3l/ja;

    .line 1174
    invoke-static {v0}, Lcom/amap/api/col/3l/ih;->a(Lcom/amap/api/col/3l/ig;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-void

    :catchall_2
    move-exception v0

    const-string v1, "ofm"

    const-string v2, "uold"

    .line 1176
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method
