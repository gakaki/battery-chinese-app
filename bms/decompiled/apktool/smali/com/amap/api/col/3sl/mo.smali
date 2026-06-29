.class public final Lcom/amap/api/col/3sl/mo;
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

    iput p1, p0, Lcom/amap/api/col/3sl/mo;->a:I

    iput-object p2, p0, Lcom/amap/api/col/3sl/mo;->b:[B

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/mo;->a:I

    return v0
.end method

.method public final b()[B
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/mo;->b:[B

    return-object v0
.end method
