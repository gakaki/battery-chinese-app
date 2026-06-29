.class public Lcom/amap/api/col/3sl/cq;
.super Ljava/lang/Object;
.source "GlShader.java"


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field private d:Z


# virtual methods
.method public final a()V
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/cq;->a:I

    if-ltz v0, :cond_0

    .line 136
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/cq;->b:I

    if-ltz v0, :cond_1

    .line 139
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    :cond_1
    iget v0, p0, Lcom/amap/api/col/3sl/cq;->c:I

    if-ltz v0, :cond_2

    .line 142
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/cq;->d:Z

    return-void
.end method
