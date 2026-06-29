.class public final enum Lcom/alipay/sdk/m/l/c;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/alipay/sdk/m/l/c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum c:Lcom/alipay/sdk/m/l/c;

.field public static final enum d:Lcom/alipay/sdk/m/l/c;

.field public static final enum e:Lcom/alipay/sdk/m/l/c;

.field public static final enum f:Lcom/alipay/sdk/m/l/c;

.field public static final enum g:Lcom/alipay/sdk/m/l/c;

.field public static final enum h:Lcom/alipay/sdk/m/l/c;

.field public static final enum i:Lcom/alipay/sdk/m/l/c;

.field public static final enum j:Lcom/alipay/sdk/m/l/c;

.field public static final synthetic k:[Lcom/alipay/sdk/m/l/c;


# instance fields
.field public a:I

.field public b:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 19

    .line 1
    new-instance v0, Lcom/alipay/sdk/m/l/c;

    const/16 v1, 0x2328

    const-string v2, "\u5904\u7406\u6210\u529f"

    const-string v3, "SUCCEEDED"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/alipay/sdk/m/l/c;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/alipay/sdk/m/l/c;->c:Lcom/alipay/sdk/m/l/c;

    .line 3
    new-instance v1, Lcom/alipay/sdk/m/l/c;

    const/16 v2, 0xfa0

    const-string v3, "\u7cfb\u7edf\u7e41\u5fd9\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    const-string v5, "FAILED"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v3}, Lcom/alipay/sdk/m/l/c;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v1, Lcom/alipay/sdk/m/l/c;->d:Lcom/alipay/sdk/m/l/c;

    .line 5
    new-instance v2, Lcom/alipay/sdk/m/l/c;

    const/16 v3, 0x1771

    const-string v5, "\u7528\u6237\u53d6\u6d88"

    const-string v7, "CANCELED"

    const/4 v8, 0x2

    invoke-direct {v2, v7, v8, v3, v5}, Lcom/alipay/sdk/m/l/c;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v2, Lcom/alipay/sdk/m/l/c;->e:Lcom/alipay/sdk/m/l/c;

    .line 7
    new-instance v3, Lcom/alipay/sdk/m/l/c;

    const/16 v5, 0x1772

    const-string v7, "\u7f51\u7edc\u8fde\u63a5\u5f02\u5e38"

    const-string v9, "NETWORK_ERROR"

    const/4 v10, 0x3

    invoke-direct {v3, v9, v10, v5, v7}, Lcom/alipay/sdk/m/l/c;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v3, Lcom/alipay/sdk/m/l/c;->f:Lcom/alipay/sdk/m/l/c;

    .line 10
    new-instance v5, Lcom/alipay/sdk/m/l/c;

    const/16 v7, 0x1777

    const-string v9, "\u652f\u4ed8\u672a\u5b8c\u6210"

    const-string v11, "ACTIVITY_NOT_START_EXIT"

    const/4 v12, 0x4

    invoke-direct {v5, v11, v12, v7, v9}, Lcom/alipay/sdk/m/l/c;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v5, Lcom/alipay/sdk/m/l/c;->g:Lcom/alipay/sdk/m/l/c;

    .line 12
    new-instance v7, Lcom/alipay/sdk/m/l/c;

    const/16 v9, 0xfa1

    const-string v11, "\u53c2\u6570\u9519\u8bef"

    const-string v13, "PARAMS_ERROR"

    const/4 v14, 0x5

    invoke-direct {v7, v13, v14, v9, v11}, Lcom/alipay/sdk/m/l/c;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v7, Lcom/alipay/sdk/m/l/c;->h:Lcom/alipay/sdk/m/l/c;

    .line 14
    new-instance v9, Lcom/alipay/sdk/m/l/c;

    const/16 v11, 0x1388

    const-string v13, "\u91cd\u590d\u8bf7\u6c42"

    const-string v15, "DOUBLE_REQUEST"

    const/16 v16, 0x0

    const/4 v4, 0x6

    invoke-direct {v9, v15, v4, v11, v13}, Lcom/alipay/sdk/m/l/c;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v9, Lcom/alipay/sdk/m/l/c;->i:Lcom/alipay/sdk/m/l/c;

    .line 16
    new-instance v11, Lcom/alipay/sdk/m/l/c;

    const/16 v13, 0x1f40

    const-string v15, "\u652f\u4ed8\u7ed3\u679c\u786e\u8ba4\u4e2d"

    const/16 v17, 0x6

    const-string v4, "PAY_WAITTING"

    const/16 v18, 0x1

    const/4 v6, 0x7

    invoke-direct {v11, v4, v6, v13, v15}, Lcom/alipay/sdk/m/l/c;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v11, Lcom/alipay/sdk/m/l/c;->j:Lcom/alipay/sdk/m/l/c;

    const/16 v4, 0x8

    .line 17
    new-array v4, v4, [Lcom/alipay/sdk/m/l/c;

    aput-object v0, v4, v16

    aput-object v1, v4, v18

    aput-object v2, v4, v8

    aput-object v3, v4, v10

    aput-object v5, v4, v12

    aput-object v7, v4, v14

    aput-object v9, v4, v17

    aput-object v11, v4, v6

    sput-object v4, Lcom/alipay/sdk/m/l/c;->k:[Lcom/alipay/sdk/m/l/c;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    iput p3, p0, Lcom/alipay/sdk/m/l/c;->a:I

    .line 3
    iput-object p4, p0, Lcom/alipay/sdk/m/l/c;->b:Ljava/lang/String;

    return-void
.end method

.method public static a(I)Lcom/alipay/sdk/m/l/c;
    .locals 1

    const/16 v0, 0xfa1

    if-eq p0, v0, :cond_5

    const/16 v0, 0x1388

    if-eq p0, v0, :cond_4

    const/16 v0, 0x1f40

    if-eq p0, v0, :cond_3

    const/16 v0, 0x2328

    if-eq p0, v0, :cond_2

    const/16 v0, 0x1771

    if-eq p0, v0, :cond_1

    const/16 v0, 0x1772

    if-eq p0, v0, :cond_0

    .line 3
    sget-object p0, Lcom/alipay/sdk/m/l/c;->d:Lcom/alipay/sdk/m/l/c;

    return-object p0

    .line 13
    :cond_0
    sget-object p0, Lcom/alipay/sdk/m/l/c;->f:Lcom/alipay/sdk/m/l/c;

    return-object p0

    .line 14
    :cond_1
    sget-object p0, Lcom/alipay/sdk/m/l/c;->e:Lcom/alipay/sdk/m/l/c;

    return-object p0

    .line 4
    :cond_2
    sget-object p0, Lcom/alipay/sdk/m/l/c;->c:Lcom/alipay/sdk/m/l/c;

    return-object p0

    .line 12
    :cond_3
    sget-object p0, Lcom/alipay/sdk/m/l/c;->j:Lcom/alipay/sdk/m/l/c;

    return-object p0

    .line 22
    :cond_4
    sget-object p0, Lcom/alipay/sdk/m/l/c;->i:Lcom/alipay/sdk/m/l/c;

    return-object p0

    .line 23
    :cond_5
    sget-object p0, Lcom/alipay/sdk/m/l/c;->h:Lcom/alipay/sdk/m/l/c;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/alipay/sdk/m/l/c;
    .locals 1

    .line 1
    const-class v0, Lcom/alipay/sdk/m/l/c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/alipay/sdk/m/l/c;

    return-object p0
.end method

.method public static values()[Lcom/alipay/sdk/m/l/c;
    .locals 1

    .line 1
    sget-object v0, Lcom/alipay/sdk/m/l/c;->k:[Lcom/alipay/sdk/m/l/c;

    invoke-virtual {v0}, [Lcom/alipay/sdk/m/l/c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/alipay/sdk/m/l/c;

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/alipay/sdk/m/l/c;->b:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/alipay/sdk/m/l/c;->b:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .locals 1

    .line 2
    iget v0, p0, Lcom/alipay/sdk/m/l/c;->a:I

    return v0
.end method

.method public b(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/alipay/sdk/m/l/c;->a:I

    return-void
.end method
