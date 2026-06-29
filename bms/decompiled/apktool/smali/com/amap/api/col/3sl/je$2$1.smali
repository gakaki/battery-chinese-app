.class final Lcom/amap/api/col/3sl/je$2$1;
.super Ljava/lang/Object;
.source "AMapLogManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/je$2;->a(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/je$2;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/je$2;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/je$2$1;->a:Lcom/amap/api/col/3sl/je$2;

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/je$2$1;->a:Lcom/amap/api/col/3sl/je$2;

    .line 361
    iget-object v0, v0, Lcom/amap/api/col/3sl/je$2;->a:Lcom/amap/api/col/3sl/je;

    invoke-static {v0}, Lcom/amap/api/col/3sl/je;->e(Lcom/amap/api/col/3sl/je;)V

    return-void
.end method
