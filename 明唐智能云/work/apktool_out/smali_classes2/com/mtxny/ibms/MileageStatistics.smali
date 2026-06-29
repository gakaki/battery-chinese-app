.class public Lcom/mtxny/ibms/MileageStatistics;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "MileageStatistics.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public barChart:Lcom/github/mikephil/charting/charts/BarChart;

.field public dataset:Lcom/github/mikephil/charting/data/BarDataSet;

.field private device_id:Ljava/lang/String;

.field public entries:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/github/mikephil/charting/data/BarEntry;",
            ">;"
        }
    .end annotation
.end field

.field flBack:Landroid/widget/FrameLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090114
    .end annotation
.end field

.field private il_time:Landroid/widget/TextView;

.field public labels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrenteDate:J

.field private mDatePicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

.field private mTimerPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

.field private max:F

.field totalTextView:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0902ac
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->entries:Ljava/util/ArrayList;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->labels:Ljava/util/ArrayList;

    const-string v0, ""

    .line 66
    iput-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->device_id:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/MileageStatistics;)Landroid/widget/TextView;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/mtxny/ibms/MileageStatistics;->il_time:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mtxny/ibms/MileageStatistics;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics;->il_time:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$102(Lcom/mtxny/ibms/MileageStatistics;J)J
    .locals 0

    .line 51
    iput-wide p1, p0, Lcom/mtxny/ibms/MileageStatistics;->mCurrenteDate:J

    return-wide p1
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/MileageStatistics;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Lcom/mtxny/ibms/MileageStatistics;->postGetMileage()V

    return-void
.end method

.method private initDatePicker()V
    .locals 9

    const-string v0, "2009-01-01"

    const/4 v1, 0x0

    .line 109
    invoke-static {v0, v1}, Lcom/mtxny/ibms/datepicker/DateFormatUtils;->str2Long(Ljava/lang/String;Z)J

    move-result-wide v5

    .line 110
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 113
    new-instance v0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    new-instance v4, Lcom/mtxny/ibms/MileageStatistics$2;

    invoke-direct {v4, p0}, Lcom/mtxny/ibms/MileageStatistics$2;-><init>(Lcom/mtxny/ibms/MileageStatistics;)V

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;JJ)V

    iput-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->mDatePicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    const/4 v1, 0x1

    .line 126
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCancelable(Z)V

    .line 128
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->mDatePicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanShowPreciseTime(Z)V

    .line 130
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->mDatePicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setScrollLoop(Z)V

    .line 132
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->mDatePicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanShowAnim(Z)V

    return-void
.end method

.method private initTimerPicker()V
    .locals 5

    .line 137
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/mtxny/ibms/datepicker/DateFormatUtils;->long2Str(JZ)Ljava/lang/String;

    move-result-object v0

    .line 139
    iget-object v1, p0, Lcom/mtxny/ibms/MileageStatistics;->il_time:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    new-instance v1, Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    new-instance v3, Lcom/mtxny/ibms/MileageStatistics$3;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/MileageStatistics$3;-><init>(Lcom/mtxny/ibms/MileageStatistics;)V

    const-string v4, "2018-01-01 00:00"

    invoke-direct {v1, p0, v3, v4, v0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/mtxny/ibms/MileageStatistics;->mTimerPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    .line 149
    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCancelable(Z)V

    .line 151
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->mTimerPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanShowPreciseTime(Z)V

    .line 153
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->mTimerPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setScrollLoop(Z)V

    .line 155
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->mTimerPicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanShowAnim(Z)V

    return-void
.end method

.method private postGetMileage()V
    .locals 6

    .line 174
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 176
    iget-wide v1, p0, Lcom/mtxny/ibms/MileageStatistics;->mCurrenteDate:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 177
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 178
    iget-wide v2, p0, Lcom/mtxny/ibms/MileageStatistics;->mCurrenteDate:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "date"

    .line 179
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/MileageStatistics;->device_id:Ljava/lang/String;

    const-string v2, "device_id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 183
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "yangyang"

    invoke-static {v2, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    new-instance v1, Lcom/mtxny/ibms/MileageStatistics$5;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/MileageStatistics$5;-><init>(Lcom/mtxny/ibms/MileageStatistics;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/mileage/index"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method


# virtual methods
.method public initEntriesAndLabelData(Lcom/mtxny/ibms/bean/MileageBean;)V
    .locals 5

    .line 223
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->entries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 224
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->labels:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 226
    :goto_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/MileageBean;->getData()Lcom/mtxny/ibms/bean/MileageBean$MileageData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 227
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/MileageBean;->getData()Lcom/mtxny/ibms/bean/MileageBean$MileageData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->getTodayMileage()F

    move-result v1

    .line 228
    new-instance v2, Ljava/math/BigDecimal;

    float-to-double v3, v1

    invoke-direct {v2, v3, v4}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v3, 0x2

    const/4 v4, 0x4

    .line 229
    invoke-virtual {v2, v3, v4}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->floatValue()F

    move-result v2

    .line 230
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->entries:Ljava/util/ArrayList;

    new-instance v4, Lcom/github/mikephil/charting/data/BarEntry;

    invoke-direct {v4, v2, v0}, Lcom/github/mikephil/charting/data/BarEntry;-><init>(FI)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 231
    iget-object v2, p0, Lcom/mtxny/ibms/MileageStatistics;->labels:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/MileageBean;->getData()Lcom/mtxny/ibms/bean/MileageBean$MileageData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/MileageBean$MileageData;->getData()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;->getDay()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 232
    iget v2, p0, Lcom/mtxny/ibms/MileageStatistics;->max:F

    cmpg-float v2, v2, v1

    if-gez v2, :cond_0

    .line 233
    iput v1, p0, Lcom/mtxny/ibms/MileageStatistics;->max:F

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 237
    :cond_1
    new-instance v0, Lcom/mtxny/ibms/MileageStatistics$6;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/MileageStatistics$6;-><init>(Lcom/mtxny/ibms/MileageStatistics;Lcom/mtxny/ibms/bean/MileageBean;)V

    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/MileageStatistics;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 243
    invoke-virtual {p0}, Lcom/mtxny/ibms/MileageStatistics;->show()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 94
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0901b9

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/MileageStatistics;->mDatePicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->show(J)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 70
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0069

    .line 71
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/MileageStatistics;->setContentView(I)V

    .line 72
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 74
    iget-object p1, p0, Lcom/mtxny/ibms/MileageStatistics;->flBack:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/mtxny/ibms/MileageStatistics$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/MileageStatistics$1;-><init>(Lcom/mtxny/ibms/MileageStatistics;)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    invoke-virtual {p0}, Lcom/mtxny/ibms/MileageStatistics;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "device_id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics;->device_id:Ljava/lang/String;

    .line 82
    invoke-direct {p0}, Lcom/mtxny/ibms/MileageStatistics;->initDatePicker()V

    const p1, 0x7f0901b9

    .line 83
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/MileageStatistics;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics;->il_time:Landroid/widget/TextView;

    .line 84
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900a4

    .line 86
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/MileageStatistics;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/github/mikephil/charting/charts/BarChart;

    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    const v0, 0x7f0f02b2

    .line 87
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/MileageStatistics;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/github/mikephil/charting/charts/BarChart;->setNoDataText(Ljava/lang/String;)V

    .line 88
    invoke-direct {p0}, Lcom/mtxny/ibms/MileageStatistics;->postGetMileage()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 104
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    .line 105
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->mDatePicker:Lcom/mtxny/ibms/datepicker/CustomDatePicker;

    invoke-virtual {v0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 161
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onResume()V

    const v0, 0x7f09009b

    .line 162
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/MileageStatistics;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 163
    new-instance v1, Lcom/mtxny/ibms/MileageStatistics$4;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/MileageStatistics$4;-><init>(Lcom/mtxny/ibms/MileageStatistics;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public show()V
    .locals 7

    .line 249
    new-instance v0, Lcom/github/mikephil/charting/data/BarDataSet;

    iget-object v1, p0, Lcom/mtxny/ibms/MileageStatistics;->entries:Ljava/util/ArrayList;

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lcom/github/mikephil/charting/data/BarDataSet;-><init>(Ljava/util/List;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->dataset:Lcom/github/mikephil/charting/data/BarDataSet;

    const-string v1, "#FF0384E6"

    .line 250
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/data/BarDataSet;->setColor(I)V

    .line 251
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->dataset:Lcom/github/mikephil/charting/data/BarDataSet;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/data/BarDataSet;->setValueTextSize(F)V

    .line 252
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->dataset:Lcom/github/mikephil/charting/data/BarDataSet;

    new-instance v3, Lcom/mtxny/ibms/MileageStatistics$7;

    invoke-direct {v3, p0}, Lcom/mtxny/ibms/MileageStatistics$7;-><init>(Lcom/mtxny/ibms/MileageStatistics;)V

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/data/BarDataSet;->setValueFormatter(Lcom/github/mikephil/charting/formatter/ValueFormatter;)V

    .line 260
    new-instance v0, Lcom/github/mikephil/charting/data/BarData;

    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->labels:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/mtxny/ibms/MileageStatistics;->dataset:Lcom/github/mikephil/charting/data/BarDataSet;

    invoke-direct {v0, v3, v4}, Lcom/github/mikephil/charting/data/BarData;-><init>(Ljava/util/List;Lcom/github/mikephil/charting/data/BarDataSet;)V

    .line 262
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3}, Lcom/github/mikephil/charting/charts/BarChart;->getAxisRight()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/github/mikephil/charting/components/YAxis;->setEnabled(Z)V

    .line 263
    iget v3, p0, Lcom/mtxny/ibms/MileageStatistics;->max:F

    float-to-double v5, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v3, v5

    .line 264
    :goto_0
    rem-int/lit8 v5, v3, 0x14

    if-eqz v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 267
    :cond_0
    iget-object v5, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v5}, Lcom/github/mikephil/charting/charts/BarChart;->getAxisLeft()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v5

    int-to-float v3, v3

    invoke-virtual {v5, v3}, Lcom/github/mikephil/charting/components/YAxis;->setAxisMaxValue(F)V

    .line 268
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3}, Lcom/github/mikephil/charting/charts/BarChart;->getAxisLeft()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v3

    const/16 v5, 0xf

    invoke-virtual {v3, v5, v4}, Lcom/github/mikephil/charting/components/YAxis;->setLabelCount(IZ)V

    .line 269
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3, v4}, Lcom/github/mikephil/charting/charts/BarChart;->setScaleEnabled(Z)V

    .line 270
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    const-string v5, "#FFFFFFFF"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v3, v6}, Lcom/github/mikephil/charting/charts/BarChart;->setBackgroundColor(I)V

    .line 271
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3}, Lcom/github/mikephil/charting/charts/BarChart;->getXAxis()Lcom/github/mikephil/charting/components/XAxis;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/github/mikephil/charting/components/XAxis;->setDrawGridLines(Z)V

    .line 272
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3}, Lcom/github/mikephil/charting/charts/BarChart;->getAxisLeft()Lcom/github/mikephil/charting/components/YAxis;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/github/mikephil/charting/components/YAxis;->setDrawGridLines(Z)V

    .line 273
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3}, Lcom/github/mikephil/charting/charts/BarChart;->getXAxis()Lcom/github/mikephil/charting/components/XAxis;

    move-result-object v3

    const/high16 v6, -0x3d740000    # -70.0f

    invoke-virtual {v3, v6}, Lcom/github/mikephil/charting/components/XAxis;->setLabelRotationAngle(F)V

    .line 274
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3}, Lcom/github/mikephil/charting/charts/BarChart;->getXAxis()Lcom/github/mikephil/charting/components/XAxis;

    move-result-object v3

    sget-object v6, Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;->BOTTOM:Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;

    invoke-virtual {v3, v6}, Lcom/github/mikephil/charting/components/XAxis;->setPosition(Lcom/github/mikephil/charting/components/XAxis$XAxisPosition;)V

    .line 277
    iget-object v3, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v3, v0}, Lcom/github/mikephil/charting/charts/BarChart;->setData(Lcom/github/mikephil/charting/data/ChartData;)V

    .line 278
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    const/16 v3, 0x1f4

    invoke-virtual {v0, v3}, Lcom/github/mikephil/charting/charts/BarChart;->animateY(I)V

    .line 280
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/charts/BarChart;->setDescription(Ljava/lang/String;)V

    .line 281
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/BarChart;->getLegend()Lcom/github/mikephil/charting/components/Legend;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/github/mikephil/charting/components/Legend;->setEnabled(Z)V

    .line 282
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/github/mikephil/charting/charts/BarChart;->setGridBackgroundColor(I)V

    .line 285
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/BarChart;->setDescriptionTextSize(F)V

    .line 287
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/charts/BarChart;->setDescriptionColor(I)V

    .line 290
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics;->barChart:Lcom/github/mikephil/charting/charts/BarChart;

    invoke-virtual {v0}, Lcom/github/mikephil/charting/charts/BarChart;->getLegend()Lcom/github/mikephil/charting/components/Legend;

    move-result-object v0

    .line 292
    sget-object v1, Lcom/github/mikephil/charting/components/Legend$LegendForm;->LINE:Lcom/github/mikephil/charting/components/Legend$LegendForm;

    invoke-virtual {v0, v1}, Lcom/github/mikephil/charting/components/Legend;->setForm(Lcom/github/mikephil/charting/components/Legend$LegendForm;)V

    .line 294
    invoke-virtual {v0, v4}, Lcom/github/mikephil/charting/components/Legend;->setEnabled(Z)V

    return-void
.end method
