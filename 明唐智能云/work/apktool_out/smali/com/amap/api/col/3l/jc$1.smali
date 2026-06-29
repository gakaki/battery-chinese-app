.class final Lcom/amap/api/col/3l/jc$1;
.super Ljava/lang/Object;
.source "BasicThreadFactory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/jc;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Runnable;

.field final synthetic b:Lcom/amap/api/col/3l/jc;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/jc;Ljava/lang/Runnable;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/amap/api/col/3l/jc$1;->b:Lcom/amap/api/col/3l/jc;

    iput-object p2, p0, Lcom/amap/api/col/3l/jc$1;->a:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 191
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/jc$1;->a:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
