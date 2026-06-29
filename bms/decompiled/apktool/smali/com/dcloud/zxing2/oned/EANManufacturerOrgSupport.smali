.class final Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;
.super Ljava/lang/Object;


# instance fields
.field private final countryIdentifiers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final ranges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->countryIdentifiers:Ljava/util/List;

    return-void
.end method

.method private add([ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;

    .line 1
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->countryIdentifiers:Ljava/util/List;

    .line 2
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private declared-synchronized initIfNeeded()V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;

    .line 1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/16 v1, 0x13

    :try_start_1
    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "US/CA"

    .line 4
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e

    const/16 v1, 0x27

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "US"

    .line 5
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x3c

    const/16 v1, 0x8b

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "US/CA"

    .line 6
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x12c

    const/16 v1, 0x17b

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "FR"

    .line 7
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x17c

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "BG"

    .line 8
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x17f

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "SI"

    .line 9
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x181

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "HR"

    .line 10
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x183

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "BA"

    .line 11
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x190

    const/16 v1, 0x1b8

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "DE"

    .line 12
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1c2

    const/16 v1, 0x1cb

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "JP"

    .line 13
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1cc

    const/16 v1, 0x1d5

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "RU"

    .line 14
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1d7

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "TW"

    .line 15
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1da

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "EE"

    .line 16
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1db

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "LV"

    .line 17
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1dc

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "AZ"

    .line 18
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1dd

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "LT"

    .line 19
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1de

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "UZ"

    .line 20
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1df

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "LK"

    .line 21
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e0

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "PH"

    .line 22
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e1

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "BY"

    .line 23
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e2

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "UA"

    .line 24
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e4

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MD"

    .line 25
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e5

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "AM"

    .line 26
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e6

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "GE"

    .line 27
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e7

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "KZ"

    .line 28
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1e9

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "HK"

    .line 29
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1ea

    const/16 v1, 0x1f3

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "JP"

    .line 30
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x1f4

    const/16 v1, 0x1fd

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "GB"

    .line 31
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x208

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "GR"

    .line 32
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x210

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "LB"

    .line 33
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x211

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "CY"

    .line 34
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x213

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MK"

    .line 35
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x217

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MT"

    .line 36
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x21b

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "IE"

    .line 37
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x21c

    const/16 v1, 0x225

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "BE/LU"

    .line 38
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x230

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "PT"

    .line 39
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x239

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "IS"

    .line 40
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x23a

    const/16 v1, 0x243

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "DK"

    .line 41
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x24e

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "PL"

    .line 42
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x252

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "RO"

    .line 43
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x257

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "HU"

    .line 44
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x258

    const/16 v1, 0x259

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "ZA"

    .line 45
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x25b

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "GH"

    .line 46
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x260

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "BH"

    .line 47
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x261

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MU"

    .line 48
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x263

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MA"

    .line 49
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x265

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "DZ"

    .line 50
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x268

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "KE"

    .line 51
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x26a

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "CI"

    .line 52
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x26b

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "TN"

    .line 53
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x26d

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "SY"

    .line 54
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x26e

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "EG"

    .line 55
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x270

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "LY"

    .line 56
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x271

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "JO"

    .line 57
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x272

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "IR"

    .line 58
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x273

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "KW"

    .line 59
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x274

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "SA"

    .line 60
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x275

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "AE"

    .line 61
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x280

    const/16 v1, 0x289

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "FI"

    .line 62
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2b2

    const/16 v1, 0x2b7

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "CN"

    .line 63
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2bc

    const/16 v1, 0x2c5

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "NO"

    .line 64
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2d9

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "IL"

    .line 65
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2da

    const/16 v1, 0x2e3

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "SE"

    .line 66
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2e4

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "GT"

    .line 67
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2e5

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "SV"

    .line 68
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2e6

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "HN"

    .line 69
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2e7

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "NI"

    .line 70
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2e8

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "CR"

    .line 71
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2e9

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "PA"

    .line 72
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2ea

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "DO"

    .line 73
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2ee

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MX"

    .line 74
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2f2

    const/16 v1, 0x2f3

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "CA"

    .line 75
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2f7

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "VE"

    .line 76
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x2f8

    const/16 v1, 0x301

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "CH"

    .line 77
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x302

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "CO"

    .line 78
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x305

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "UY"

    .line 79
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x307

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "PE"

    .line 80
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x309

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "BO"

    .line 81
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x30b

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "AR"

    .line 82
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x30c

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "CL"

    .line 83
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x310

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "PY"

    .line 84
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x311

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "PE"

    .line 85
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x312

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "EC"

    .line 86
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x315

    const/16 v1, 0x316

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "BR"

    .line 87
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x320

    const/16 v1, 0x347

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "IT"

    .line 88
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x348

    const/16 v1, 0x351

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "ES"

    .line 89
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x352

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "CU"

    .line 90
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x35a

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "SK"

    .line 91
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x35b

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "CZ"

    .line 92
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x35c

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "YU"

    .line 93
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x361

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MN"

    .line 94
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x363

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "KP"

    .line 95
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x364

    const/16 v1, 0x365

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "TR"

    .line 96
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x366

    const/16 v1, 0x36f

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "NL"

    .line 97
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x370

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "KR"

    .line 98
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x375

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "TH"

    .line 99
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x378

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "SG"

    .line 100
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x37a

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "IN"

    .line 101
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x37d

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "VN"

    .line 102
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x380

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "PK"

    .line 103
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x383

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "ID"

    .line 104
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x384

    const/16 v1, 0x397

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "AT"

    .line 105
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x3a2

    const/16 v1, 0x3ab

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "AU"

    .line 106
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x3ac

    const/16 v1, 0x3b5

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const-string v1, "AZ"

    .line 107
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x3bb

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MY"

    .line 108
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V

    const/16 v0, 0x3be

    filled-new-array {v0}, [I

    move-result-object v0

    const-string v1, "MO"

    .line 109
    invoke-direct {p0, v0, v1}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->add([ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method lookupCountryIdentifier(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1
    invoke-direct {p0}, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->initIfNeeded()V

    const/4 v0, 0x3

    const/4 v1, 0x0

    .line 2
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;

    .line 3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    if-ge v2, v0, :cond_3

    iget-object v4, p0, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->ranges:Ljava/util/List;

    .line 5
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 6
    aget v5, v4, v1

    if-ge p1, v5, :cond_0

    return-object v3

    .line 10
    :cond_0
    array-length v3, v4

    const/4 v6, 0x1

    if-ne v3, v6, :cond_1

    goto :goto_1

    :cond_1
    aget v5, v4, v6

    :goto_1
    if-gt p1, v5, :cond_2

    iget-object p1, p0, Lcom/dcloud/zxing2/oned/EANManufacturerOrgSupport;->countryIdentifiers:Ljava/util/List;

    .line 12
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v3
.end method
