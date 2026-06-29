.class public Lc/t/m/g/b1$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/b1;->b()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    new-instance v0, Lc/t/m/g/b1;

    new-instance v1, Lc/t/m/g/b1$a$a;

    invoke-direct {v1, p0}, Lc/t/m/g/b1$a$a;-><init>(Lc/t/m/g/b1$a;)V

    invoke-direct {v0, v1}, Lc/t/m/g/b1;-><init>(Lc/t/m/g/a1;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "OaidTool"

    const-string v2, "getOaid error."

    .line 20
    invoke-static {v1, v2, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
