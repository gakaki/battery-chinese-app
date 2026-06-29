.class public final Lcom/amap/api/col/3l/kh$a;
.super Ljava/lang/Object;
.source "RssiManager.java"

# interfaces
.implements Lcom/amap/api/col/3l/kf;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/kh;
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

    .line 113
    iput p1, p0, Lcom/amap/api/col/3l/kh$a;->a:I

    .line 114
    iput p2, p0, Lcom/amap/api/col/3l/kh$a;->b:I

    .line 115
    iput p3, p0, Lcom/amap/api/col/3l/kh$a;->c:I

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    .line 120
    iget v0, p0, Lcom/amap/api/col/3l/kh$a;->a:I

    iget v1, p0, Lcom/amap/api/col/3l/kh$a;->b:I

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/kh;->a(II)J

    move-result-wide v0

    return-wide v0
.end method

.method public final b()I
    .locals 1

    .line 125
    iget v0, p0, Lcom/amap/api/col/3l/kh$a;->c:I

    return v0
.end method
