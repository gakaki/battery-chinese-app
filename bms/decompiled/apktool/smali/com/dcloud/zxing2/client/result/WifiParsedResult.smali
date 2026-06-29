.class public final Lcom/dcloud/zxing2/client/result/WifiParsedResult;
.super Lcom/dcloud/zxing2/client/result/ParsedResult;


# instance fields
.field private final hidden:Z

.field private final networkEncryption:Ljava/lang/String;

.field private final password:Ljava/lang/String;

.field private final ssid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/dcloud/zxing2/client/result/WifiParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 2
    sget-object v0, Lcom/dcloud/zxing2/client/result/ParsedResultType;->WIFI:Lcom/dcloud/zxing2/client/result/ParsedResultType;

    invoke-direct {p0, v0}, Lcom/dcloud/zxing2/client/result/ParsedResult;-><init>(Lcom/dcloud/zxing2/client/result/ParsedResultType;)V

    iput-object p2, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->ssid:Ljava/lang/String;

    iput-object p1, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->networkEncryption:Ljava/lang/String;

    iput-object p3, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->password:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->hidden:Z

    return-void
.end method


# virtual methods
.method public getDisplayResult()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v1, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->ssid:Ljava/lang/String;

    .line 2
    invoke-static {v1, v0}, Lcom/dcloud/zxing2/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    iget-object v1, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->networkEncryption:Ljava/lang/String;

    .line 3
    invoke-static {v1, v0}, Lcom/dcloud/zxing2/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    iget-object v1, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->password:Ljava/lang/String;

    .line 4
    invoke-static {v1, v0}, Lcom/dcloud/zxing2/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    iget-boolean v1, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->hidden:Z

    .line 5
    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/dcloud/zxing2/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    .line 6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNetworkEncryption()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->networkEncryption:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getSsid()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->ssid:Ljava/lang/String;

    return-object v0
.end method

.method public isHidden()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dcloud/zxing2/client/result/WifiParsedResult;->hidden:Z

    return v0
.end method
