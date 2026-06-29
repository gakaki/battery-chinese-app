.class public final Lcom/amap/api/col/3l/jb;
.super Lcom/amap/api/col/3l/ja;
.source "WiFiUplateStrategy.java"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 16
    invoke-direct {p0}, Lcom/amap/api/col/3l/ja;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/amap/api/col/3l/jb;->b:Z

    .line 17
    iput-object p1, p0, Lcom/amap/api/col/3l/jb;->a:Landroid/content/Context;

    .line 18
    iput-boolean p2, p0, Lcom/amap/api/col/3l/jb;->b:Z

    return-void
.end method


# virtual methods
.method protected final c()Z
    .locals 2

    .line 30
    iget-object v0, p0, Lcom/amap/api/col/3l/jb;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fm;->j(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/amap/api/col/3l/jb;->b:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    return v1
.end method
