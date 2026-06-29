.class public Lcom/g/gysdk/GyConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/GyConfig$Builder;
    }
.end annotation


# instance fields
.field final a:Landroid/content/Context;

.field final b:Ljava/lang/String;

.field final c:Ljava/lang/String;

.field final d:Ljava/lang/String;

.field final e:Ljava/lang/String;

.field final f:Ljava/lang/String;

.field final g:Ljava/lang/String;

.field final h:Ljava/lang/String;

.field final i:Z

.field final j:Z

.field final k:Z

.field final l:Lcom/g/gysdk/GyCallBack;


# direct methods
.method constructor <init>(Lcom/g/gysdk/GyConfig$Builder;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->a(Lcom/g/gysdk/GyConfig$Builder;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->b(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->b:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->c(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->c:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->d(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->d:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->e(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->e:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->f(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->f:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->g(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->g:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->h(Lcom/g/gysdk/GyConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->h:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->i(Lcom/g/gysdk/GyConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/g/gysdk/GyConfig;->i:Z

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->j(Lcom/g/gysdk/GyConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/g/gysdk/GyConfig;->j:Z

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->k(Lcom/g/gysdk/GyConfig$Builder;)Lcom/g/gysdk/GyCallBack;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/GyConfig;->l:Lcom/g/gysdk/GyCallBack;

    invoke-static {p1}, Lcom/g/gysdk/GyConfig$Builder;->l(Lcom/g/gysdk/GyConfig$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/g/gysdk/GyConfig;->k:Z

    return-void
.end method

.method public static with(Landroid/content/Context;)Lcom/g/gysdk/GyConfig$Builder;
    .locals 1

    new-instance v0, Lcom/g/gysdk/GyConfig$Builder;

    invoke-direct {v0, p0}, Lcom/g/gysdk/GyConfig$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public callBack()Lcom/g/gysdk/GyCallBack;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->l:Lcom/g/gysdk/GyCallBack;

    return-object v0
.end method

.method public channel()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->h:Ljava/lang/String;

    return-object v0
.end method

.method public context()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->a:Landroid/content/Context;

    return-object v0
.end method

.method public debug()Z
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/GyConfig;->i:Z

    return v0
.end method

.method public eLoginDebug()Z
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/GyConfig;->j:Z

    return v0
.end method

.method public mobileAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->d:Ljava/lang/String;

    return-object v0
.end method

.method public mobileAppKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->e:Ljava/lang/String;

    return-object v0
.end method

.method public preLoginUseCache()Z
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/GyConfig;->k:Z

    return v0
.end method

.method public telecomAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->f:Ljava/lang/String;

    return-object v0
.end method

.method public telecomAppKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->g:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GyConfig{context="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", unicomAppId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', unicomAppKey=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mobileAppId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mobileAppKey=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', telecomAppId=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', telecomAppKey=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', channel=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', debug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/g/gysdk/GyConfig;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", eLoginDebug="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/g/gysdk/GyConfig;->j:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", preLoginUseCache="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/g/gysdk/GyConfig;->k:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", callBack="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GyConfig;->l:Lcom/g/gysdk/GyCallBack;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public unicomAppId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->b:Ljava/lang/String;

    return-object v0
.end method

.method public unicomAppKey()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyConfig;->c:Ljava/lang/String;

    return-object v0
.end method
