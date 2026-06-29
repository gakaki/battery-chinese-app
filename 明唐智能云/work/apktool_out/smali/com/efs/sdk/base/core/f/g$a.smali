.class final Lcom/efs/sdk/base/core/f/g$a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/efs/sdk/base/core/f/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/efs/sdk/base/core/f/g$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 113
    iput-object p1, p0, Lcom/efs/sdk/base/core/f/g$a;->a:Ljava/lang/String;

    .line 114
    iput-object p2, p0, Lcom/efs/sdk/base/core/f/g$a;->b:Ljava/lang/String;

    .line 115
    iput-object p3, p0, Lcom/efs/sdk/base/core/f/g$a;->c:Ljava/lang/String;

    return-void
.end method
