.class public final Lcom/amap/api/col/3l/jo;
.super Ljava/lang/Object;
.source "CollectionData.java"


# instance fields
.field private a:I

.field private b:[B


# direct methods
.method public constructor <init>(I[B)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/amap/api/col/3l/jo;->a:I

    .line 32
    iput-object p2, p0, Lcom/amap/api/col/3l/jo;->b:[B

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 36
    iget v0, p0, Lcom/amap/api/col/3l/jo;->a:I

    return v0
.end method

.method public final b()[B
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/amap/api/col/3l/jo;->b:[B

    return-object v0
.end method
