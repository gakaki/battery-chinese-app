.class public Lcom/g/gysdk/GYResponse;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:I

.field private final c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/g/gysdk/GYResponse;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/g/gysdk/GYResponse;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/g/gysdk/GYResponse;->a:Ljava/lang/String;

    iget-object v0, p1, Lcom/g/gysdk/GYResponse;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/g/gysdk/GYResponse;->c:Ljava/lang/String;

    iget-object p1, p1, Lcom/g/gysdk/GYResponse;->d:Ljava/lang/String;

    iput-object p1, p0, Lcom/g/gysdk/GYResponse;->d:Ljava/lang/String;

    iput p2, p0, Lcom/g/gysdk/GYResponse;->b:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/g/gysdk/GYResponse;->a:Ljava/lang/String;

    iput p2, p0, Lcom/g/gysdk/GYResponse;->b:I

    iput-object p3, p0, Lcom/g/gysdk/GYResponse;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/g/gysdk/GYResponse;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/GYResponse;->d:Ljava/lang/String;

    return-void
.end method

.method public getCode()I
    .locals 1

    iget v0, p0, Lcom/g/gysdk/GYResponse;->b:I

    return v0
.end method

.method public getGyuid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GYResponse;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getMsg()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GYResponse;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getOperator()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GYResponse;->c:Ljava/lang/String;

    return-object v0
.end method

.method public isSuccess()Z
    .locals 2

    iget v0, p0, Lcom/g/gysdk/GYResponse;->b:I

    sget-object v1, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    iget v1, v1, Lcom/g/gysdk/GyCode;->value:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GYResponse{gyuid=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/GYResponse;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', success="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/g/gysdk/GYResponse;->isSuccess()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/g/gysdk/GYResponse;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", operator=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GYResponse;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', msg=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/g/gysdk/GYResponse;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
