.class public Lcom/ali/telescope/internal/plugins/MethodCheck;
.super Ljava/lang/Object;
.source "MethodCheck.java"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    invoke-static {}, Lcom/ali/telescope/internal/plugins/b;->d()V

    .line 16
    invoke-static {}, Lcom/ali/telescope/internal/plugins/MethodCheck;->check()V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "check called"

    .line 17
    invoke-static {v1, v0}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native check()V
.end method
