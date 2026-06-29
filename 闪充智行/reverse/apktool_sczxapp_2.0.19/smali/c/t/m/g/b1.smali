.class public Lc/t/m/g/b1;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/d1$b;


# static fields
.field public static volatile d:Ljava/lang/String; = ""

.field public static volatile e:Z = false


# instance fields
.field public a:Landroid/content/Context;

.field public b:Lc/t/m/g/d1;

.field public c:Lc/t/m/g/a1;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lc/t/m/g/a1;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/b1;->a:Landroid/content/Context;

    .line 3
    iput-object p1, p0, Lc/t/m/g/b1;->c:Lc/t/m/g/a1;

    const-string p1, "OaidTool"

    const-string v0, "OaidTool in."

    .line 4
    invoke-static {p1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    new-instance p1, Lc/t/m/g/d1;

    invoke-direct {p1, p0}, Lc/t/m/g/d1;-><init>(Lc/t/m/g/d1$b;)V

    iput-object p1, p0, Lc/t/m/g/b1;->b:Lc/t/m/g/d1;

    .line 6
    iget-object v0, p0, Lc/t/m/g/b1;->a:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lc/t/m/g/d1;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/b1;->d:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2
    sput-object p0, Lc/t/m/g/b1;->d:Ljava/lang/String;

    return-object p0
.end method

.method public static declared-synchronized b()Ljava/lang/String;
    .locals 7

    const-class v0, Lc/t/m/g/b1;

    monitor-enter v0

    .line 1
    :try_start_0
    sget-object v1, Lc/t/m/g/b1;->d:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2
    invoke-static {}, Lc/t/m/g/f5;->a()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "loc_id_oaid"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Lc/t/m/g/f5;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lc/t/m/g/b1;->d:Ljava/lang/String;

    .line 6
    :cond_0
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-static {}, Lc/t/m/g/g5;->o()Ljava/lang/String;

    move-result-object v1

    const-string v3, "com.tencent.map"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 9
    :goto_0
    sget-boolean v3, Lc/t/m/g/b1;->e:Z

    if-nez v3, :cond_2

    if-eqz v1, :cond_2

    .line 10
    sput-boolean v2, Lc/t/m/g/b1;->e:Z

    .line 12
    new-instance v1, Lc/t/m/g/b1$a;

    invoke-direct {v1}, Lc/t/m/g/b1$a;-><init>()V

    .line 41
    new-instance v2, Lc/t/m/g/b1$b;

    invoke-direct {v2, v1}, Lc/t/m/g/b1$b;-><init>(Ljava/lang/Runnable;)V

    .line 67
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 68
    invoke-static {}, Lc/t/m/g/f5;->a()Landroid/content/SharedPreferences;

    move-result-object v1

    const-wide/16 v5, 0x0

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v6, "loc_id_oaid_time"

    invoke-static {v1, v6, v5}, Lc/t/m/g/f5;->a(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 69
    invoke-static {}, Lc/t/m/g/g5;->s()Z

    move-result v1

    if-nez v1, :cond_2

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    const-wide/32 v5, 0x19bfcc00

    cmp-long v1, v3, v5

    if-ltz v1, :cond_2

    .line 71
    invoke-static {v2}, Lc/t/m/g/h5;->a(Lc/t/m/g/r4;)V

    .line 74
    :cond_2
    sget-object v1, Lc/t/m/g/b1;->d:Ljava/lang/String;

    invoke-static {v1}, Lc/t/m/g/g5;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public a(Ljava/lang/String;Z)V
    .locals 2

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OnIdsAvalid====> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OaidTool"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    iget-object v0, p0, Lc/t/m/g/b1;->c:Lc/t/m/g/a1;

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 6
    :goto_0
    invoke-interface {v0, p1}, Lc/t/m/g/a1;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p1, "OnIdsAvalid====> listener null"

    .line 8
    invoke-static {v1, p1}, Lc/t/m/g/u4;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
