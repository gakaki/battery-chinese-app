.class public final Lcom/amap/api/col/3sl/nh$a;
.super Ljava/lang/Object;
.source "RssiManager.java"

# interfaces
.implements Lcom/amap/api/col/3sl/nf;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/nh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:I


# direct methods
.method constructor <init>(III)V
    .locals 0

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/amap/api/col/3sl/nh$a;->a:I

    iput p2, p0, Lcom/amap/api/col/3sl/nh$a;->b:I

    iput p3, p0, Lcom/amap/api/col/3sl/nh$a;->c:I

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    iget v0, p0, Lcom/amap/api/col/3sl/nh$a;->a:I

    iget v1, p0, Lcom/amap/api/col/3sl/nh$a;->b:I

    .line 120
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/nh;->a(II)J

    move-result-wide v0

    return-wide v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/nh$a;->c:I

    return v0
.end method
