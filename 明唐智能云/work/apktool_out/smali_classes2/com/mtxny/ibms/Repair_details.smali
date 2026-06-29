.class public Lcom/mtxny/ibms/Repair_details;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "Repair_details.java"


# instance fields
.field private id:Ljava/lang/String;

.field llImages:Landroid/widget/LinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901a7
    .end annotation
.end field

.field tvConent:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090325
    .end annotation
.end field

.field tvDeviceNo:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090328
    .end annotation
.end field

.field tvIMEI:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09032c
    .end annotation
.end field

.field tvStatus:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090331
    .end annotation
.end field

.field tvType:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090334
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/Repair_details;Lcom/mtxny/ibms/bean/RepairsDetailBean;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Repair_details;->loadDiyImages(Lcom/mtxny/ibms/bean/RepairsDetailBean;)V

    return-void
.end method

.method private getRepairsDetail()V
    .locals 3

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 78
    iget-object v1, p0, Lcom/mtxny/ibms/Repair_details;->id:Ljava/lang/String;

    const-string v2, "id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 80
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    new-instance v1, Lcom/mtxny/ibms/Repair_details$3;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Repair_details$3;-><init>(Lcom/mtxny/ibms/Repair_details;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/repairs/detail"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private loadDiyImages(Lcom/mtxny/ibms/bean/RepairsDetailBean;)V
    .locals 4

    .line 119
    :try_start_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean;->getData()Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->getReport_content_imgs()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 120
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 121
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 123
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->getScreenWidth(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0x9b

    invoke-static {v3, p0}, Lcom/mtxny/ibms/util/CommonUtils;->dp2px(ILandroid/content/Context;)I

    move-result v3

    sub-int/2addr v2, v3

    const v3, 0x7f080086

    .line 122
    invoke-static {v1, v0, v2, v3, v3}, Lcom/mtxny/ibms/image/ViewAdapter;->setDIYImageUri(Landroid/widget/ImageView;Ljava/lang/String;III)V

    .line 126
    iget-object v0, p0, Lcom/mtxny/ibms/Repair_details;->llImages:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 131
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 47
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0082

    .line 48
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Repair_details;->setContentView(I)V

    .line 50
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/Repair_details;->addActivity(Landroid/app/Activity;)V

    .line 51
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 53
    invoke-virtual {p0}, Lcom/mtxny/ibms/Repair_details;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "id"

    .line 54
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/Repair_details;->id:Ljava/lang/String;

    .line 56
    invoke-direct {p0}, Lcom/mtxny/ibms/Repair_details;->getRepairsDetail()V

    const p1, 0x7f09009d

    .line 58
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Repair_details;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 59
    new-instance v0, Lcom/mtxny/ibms/Repair_details$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Repair_details$1;-><init>(Lcom/mtxny/ibms/Repair_details;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 66
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Repair_details;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/Repair_details$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Repair_details$2;-><init>(Lcom/mtxny/ibms/Repair_details;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
