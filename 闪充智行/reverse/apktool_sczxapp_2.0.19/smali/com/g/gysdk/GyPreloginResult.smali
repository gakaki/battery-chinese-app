.class public Lcom/g/gysdk/GyPreloginResult;
.super Ljava/lang/Object;


# instance fields
.field private a:Z

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getOperator()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyPreloginResult;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getPrivacyName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyPreloginResult;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getPrivacyUrl()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/GyPreloginResult;->c:Ljava/lang/String;

    return-object v0
.end method

.method public isValid()Z
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/GyPreloginResult;->a:Z

    return v0
.end method

.method public setOperator(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/GyPreloginResult;->d:Ljava/lang/String;

    return-void
.end method

.method public setPrivacyName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/GyPreloginResult;->b:Ljava/lang/String;

    return-void
.end method

.method public setPrivacyUrl(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/GyPreloginResult;->c:Ljava/lang/String;

    return-void
.end method

.method public setValid(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/GyPreloginResult;->a:Z

    return-void
.end method
