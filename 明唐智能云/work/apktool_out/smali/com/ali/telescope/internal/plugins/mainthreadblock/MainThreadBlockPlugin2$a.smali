.class Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;
.super Ljava/lang/Object;
.source "MainThreadBlockPlugin2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/StackTraceElement;

.field c:J

.field d:J


# direct methods
.method private constructor <init>(Ljava/lang/StackTraceElement;)V
    .locals 2

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 273
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->a:Ljava/lang/StackTraceElement;

    .line 274
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->c:J

    .line 275
    iput-wide v0, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->d:J

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/StackTraceElement;Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$1;)V
    .locals 0

    .line 266
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;-><init>(Ljava/lang/StackTraceElement;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 5

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 280
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->a:Ljava/lang/StackTraceElement;

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->a:Ljava/lang/StackTraceElement;

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " enterTime:"

    .line 281
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " exitTime:"

    .line 282
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " cost:"

    .line 283
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->d:J

    iget-wide v3, p0, Lcom/ali/telescope/internal/plugins/mainthreadblock/MainThreadBlockPlugin2$a;->c:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 285
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
