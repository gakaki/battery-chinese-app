.class public Lcom/mtxny/ibms/datepicker/CustomDatePicker;
.super Ljava/lang/Object;
.source "CustomDatePicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/mtxny/ibms/datepicker/PickerView$OnSelectListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;
    }
.end annotation


# static fields
.field private static final LINKAGE_DELAY_DEFAULT:J = 0x64L

.field private static final MAX_HOUR_UNIT:I = 0x17

.field private static final MAX_MINUTE_UNIT:I = 0x3b

.field private static final MAX_MONTH_UNIT:I = 0xc

.field private static final SCROLL_UNIT_HOUR:I = 0x1

.field private static final SCROLL_UNIT_MINUTE:I = 0x2


# instance fields
.field private mBeginDay:I

.field private mBeginMonth:I

.field private mBeginTime:Ljava/util/Calendar;

.field private mBeginYear:I

.field private mCallback:Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;

.field private mCanDialogShow:Z

.field private mCanShowPreciseTime:Z

.field private mContext:Landroid/content/Context;

.field private mDayUnits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mDecimalFormat:Ljava/text/DecimalFormat;

.field private mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

.field private mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

.field private mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

.field private mEndDay:I

.field private mEndMonth:I

.field private mEndTime:Ljava/util/Calendar;

.field private mEndYear:I

.field private mHourUnits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMinuteUnits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMonthUnits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPickerDialog:Landroid/app/Dialog;

.field private mScrollUnits:I

.field private mSelectedTime:Ljava/util/Calendar;

.field private mYearUnits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;JJ)V
    .locals 3

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mYearUnits:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mMonthUnits:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDayUnits:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mHourUnits:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mMinuteUnits:Ljava/util/List;

    .line 41
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "00"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDecimalFormat:Ljava/text/DecimalFormat;

    const/4 v0, 0x3

    .line 44
    iput v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mScrollUnits:I

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-lez v2, :cond_1

    cmp-long v0, p3, p5

    if-ltz v0, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    iput-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mContext:Landroid/content/Context;

    .line 99
    iput-object p2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mCallback:Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;

    .line 100
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    .line 101
    invoke-virtual {p1, p3, p4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 102
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndTime:Ljava/util/Calendar;

    .line 103
    invoke-virtual {p1, p5, p6}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 104
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    .line 106
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->initView()V

    .line 107
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->initData()V

    const/4 p1, 0x1

    .line 108
    iput-boolean p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mCanDialogShow:Z

    return-void

    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 94
    iput-boolean p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mCanDialogShow:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    .line 80
    invoke-static {p3, v0}, Lcom/mtxny/ibms/datepicker/DateFormatUtils;->str2Long(Ljava/lang/String;Z)J

    move-result-wide v4

    .line 81
    invoke-static {p4, v0}, Lcom/mtxny/ibms/datepicker/DateFormatUtils;->str2Long(Ljava/lang/String;Z)J

    move-result-wide v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 80
    invoke-direct/range {v1 .. v7}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;JJ)V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/datepicker/CustomDatePicker;ZJ)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->linkageDayUnit(ZJ)V

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/datepicker/CustomDatePicker;ZJ)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->linkageHourUnit(ZJ)V

    return-void
.end method

.method private canShow()Z
    .locals 1

    .line 411
    iget-boolean v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mCanDialogShow:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getValueInRange(III)I
    .locals 0

    if-ge p1, p2, :cond_0

    return p2

    :cond_0
    if-le p1, p3, :cond_1

    return p3

    :cond_1
    return p1
.end method

.method private initData()V
    .locals 7

    .line 193
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    iget-object v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 195
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginYear:I

    .line 197
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginMonth:I

    .line 198
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    const/4 v3, 0x5

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginDay:I

    .line 201
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndTime:Ljava/util/Calendar;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndYear:I

    .line 202
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndTime:Ljava/util/Calendar;

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/2addr v0, v1

    iput v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndMonth:I

    .line 203
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndTime:Ljava/util/Calendar;

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    iput v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndDay:I

    .line 206
    iget v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginYear:I

    iget v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndYear:I

    const/4 v4, 0x0

    if-eq v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 207
    iget v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginMonth:I

    iget v5, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndMonth:I

    if-eq v2, v5, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-nez v2, :cond_2

    .line 208
    iget v5, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginDay:I

    iget v6, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndDay:I

    if-eq v5, v6, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    const/16 v4, 0x3b

    const/16 v5, 0x17

    if-eqz v0, :cond_3

    const/16 v0, 0xc

    .line 211
    iget-object v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    invoke-virtual {v1, v3}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v1

    invoke-direct {p0, v0, v1, v5, v4}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->initDateUnits(IIII)V

    goto :goto_3

    :cond_3
    if-eqz v2, :cond_4

    .line 213
    iget v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndMonth:I

    iget-object v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    invoke-virtual {v1, v3}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v1

    invoke-direct {p0, v0, v1, v5, v4}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->initDateUnits(IIII)V

    goto :goto_3

    :cond_4
    if-eqz v1, :cond_5

    .line 215
    iget v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndMonth:I

    iget v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndDay:I

    invoke-direct {p0, v0, v1, v5, v4}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->initDateUnits(IIII)V

    :cond_5
    :goto_3
    return-void
.end method

.method private initDateUnits(IIII)V
    .locals 3

    .line 220
    iget p3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginYear:I

    :goto_0
    iget p4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndYear:I

    if-gt p3, p4, :cond_0

    .line 221
    iget-object p4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mYearUnits:Ljava/util/List;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 224
    :cond_0
    iget p3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginMonth:I

    :goto_1
    if-gt p3, p1, :cond_1

    .line 225
    iget-object p4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mMonthUnits:Ljava/util/List;

    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDecimalFormat:Ljava/text/DecimalFormat;

    int-to-long v1, p3

    invoke-virtual {v0, v1, v2}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 228
    :cond_1
    iget p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginDay:I

    :goto_2
    if-gt p1, p2, :cond_2

    .line 229
    iget-object p3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDayUnits:Ljava/util/List;

    iget-object p4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDecimalFormat:Ljava/text/DecimalFormat;

    int-to-long v0, p1

    invoke-virtual {p4, v0, v1}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 234
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object p2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mYearUnits:Ljava/util/List;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/datepicker/PickerView;->setDataList(Ljava/util/List;)V

    .line 235
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/datepicker/PickerView;->setSelected(I)V

    .line 236
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object p3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mMonthUnits:Ljava/util/List;

    invoke-virtual {p1, p3}, Lcom/mtxny/ibms/datepicker/PickerView;->setDataList(Ljava/util/List;)V

    .line 237
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/datepicker/PickerView;->setSelected(I)V

    .line 238
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object p3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDayUnits:Ljava/util/List;

    invoke-virtual {p1, p3}, Lcom/mtxny/ibms/datepicker/PickerView;->setDataList(Ljava/util/List;)V

    .line 239
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/datepicker/PickerView;->setSelected(I)V

    .line 242
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanScroll()V

    return-void
.end method

.method private varargs initScrollUnit([Ljava/lang/Integer;)V
    .locals 4

    if-eqz p1, :cond_1

    .line 492
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    .line 495
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 496
    iget v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mScrollUnits:I

    xor-int/2addr v2, v3

    iput v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mScrollUnits:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x3

    .line 493
    iput p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mScrollUnits:I

    :cond_2
    return-void
.end method

.method private initView()V
    .locals 3

    .line 112
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mContext:Landroid/content/Context;

    const v2, 0x7f100212

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    const/4 v1, 0x1

    .line 113
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 114
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    const v1, 0x7f0c003b

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    .line 116
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x50

    .line 119
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v2, -0x1

    .line 120
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    .line 121
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 122
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    const v1, 0x7f09033d

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    const v1, 0x7f09033e

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    const v1, 0x7f0900f3

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/datepicker/PickerView;

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    .line 130
    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/datepicker/PickerView;->setOnSelectListener(Lcom/mtxny/ibms/datepicker/PickerView$OnSelectListener;)V

    .line 131
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    const v1, 0x7f0900f2

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/datepicker/PickerView;

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    .line 132
    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/datepicker/PickerView;->setOnSelectListener(Lcom/mtxny/ibms/datepicker/PickerView$OnSelectListener;)V

    .line 133
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    const v1, 0x7f0900f1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/datepicker/PickerView;

    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    .line 134
    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/datepicker/PickerView;->setOnSelectListener(Lcom/mtxny/ibms/datepicker/PickerView$OnSelectListener;)V

    return-void
.end method

.method private linkageDayUnit(ZJ)V
    .locals 8

    .line 309
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 310
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    .line 311
    iget v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginYear:I

    iget v4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndYear:I

    const/4 v5, 0x5

    if-ne v3, v4, :cond_0

    iget v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginMonth:I

    iget v4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndMonth:I

    if-ne v3, v4, :cond_0

    .line 312
    iget v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginDay:I

    .line 313
    iget v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndDay:I

    goto :goto_0

    .line 314
    :cond_0
    iget v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginYear:I

    if-ne v0, v3, :cond_1

    iget v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginMonth:I

    if-ne v2, v3, :cond_1

    .line 315
    iget v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginDay:I

    .line 316
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v0

    goto :goto_0

    .line 317
    :cond_1
    iget v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndYear:I

    if-ne v0, v3, :cond_2

    iget v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndMonth:I

    if-ne v2, v0, :cond_2

    .line 319
    iget v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndDay:I

    goto :goto_0

    .line 322
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v0

    .line 325
    :goto_0
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDayUnits:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    move v2, v1

    :goto_1
    if-gt v2, v0, :cond_3

    .line 327
    iget-object v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDayUnits:Ljava/util/List;

    iget-object v4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDecimalFormat:Ljava/text/DecimalFormat;

    int-to-long v6, v2

    invoke-virtual {v4, v6, v7}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 329
    :cond_3
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDayUnits:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/mtxny/ibms/datepicker/PickerView;->setDataList(Ljava/util/List;)V

    .line 331
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {v2, v5}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-direct {p0, v2, v1, v0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->getValueInRange(III)I

    move-result v0

    .line 332
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {v2, v5, v0}, Ljava/util/Calendar;->set(II)V

    .line 333
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    sub-int/2addr v0, v1

    invoke-virtual {v2, v0}, Lcom/mtxny/ibms/datepicker/PickerView;->setSelected(I)V

    if-eqz p1, :cond_4

    .line 335
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/datepicker/PickerView;->startAnim()V

    .line 338
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    new-instance v1, Lcom/mtxny/ibms/datepicker/CustomDatePicker$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/mtxny/ibms/datepicker/CustomDatePicker$2;-><init>(Lcom/mtxny/ibms/datepicker/CustomDatePicker;ZJ)V

    invoke-virtual {v0, v1, p2, p3}, Lcom/mtxny/ibms/datepicker/PickerView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private linkageHourUnit(ZJ)V
    .locals 0

    .line 353
    iget p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mScrollUnits:I

    const/4 p2, 0x1

    and-int/2addr p1, p2

    if-ne p1, p2, :cond_0

    .line 356
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    .line 357
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    .line 358
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->get(I)I

    :cond_0
    return-void
.end method

.method private linkageMinuteUnit(Z)V
    .locals 2

    .line 373
    iget p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mScrollUnits:I

    const/4 v0, 0x2

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    .line 376
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    .line 377
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    .line 378
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    .line 379
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->get(I)I

    .line 383
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setCanScroll()V

    return-void
.end method

.method private linkageMonthUnit(ZJ)V
    .locals 8

    .line 261
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 262
    iget v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginYear:I

    iget v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndYear:I

    const/16 v4, 0xc

    if-ne v2, v3, :cond_0

    .line 263
    iget v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginMonth:I

    .line 264
    iget v4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndMonth:I

    goto :goto_0

    :cond_0
    if-ne v0, v2, :cond_1

    .line 266
    iget v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginMonth:I

    goto :goto_0

    :cond_1
    if-ne v0, v3, :cond_2

    .line 270
    iget v4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndMonth:I

    :cond_2
    const/4 v0, 0x1

    .line 277
    :goto_0
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mMonthUnits:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    move v2, v0

    :goto_1
    if-gt v2, v4, :cond_3

    .line 279
    iget-object v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mMonthUnits:Ljava/util/List;

    iget-object v5, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDecimalFormat:Ljava/text/DecimalFormat;

    int-to-long v6, v2

    invoke-virtual {v5, v6, v7}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 281
    :cond_3
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object v3, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mMonthUnits:Ljava/util/List;

    invoke-virtual {v2, v3}, Lcom/mtxny/ibms/datepicker/PickerView;->setDataList(Ljava/util/List;)V

    .line 284
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {p0, v2, v0, v4}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->getValueInRange(III)I

    move-result v1

    .line 285
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    add-int/lit8 v4, v1, -0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    .line 286
    iget-object v2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    sub-int/2addr v1, v0

    invoke-virtual {v2, v1}, Lcom/mtxny/ibms/datepicker/PickerView;->setSelected(I)V

    if-eqz p1, :cond_4

    .line 288
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/datepicker/PickerView;->startAnim()V

    .line 292
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    new-instance v1, Lcom/mtxny/ibms/datepicker/CustomDatePicker$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/mtxny/ibms/datepicker/CustomDatePicker$1;-><init>(Lcom/mtxny/ibms/datepicker/CustomDatePicker;ZJ)V

    invoke-virtual {v0, v1, p2, p3}, Lcom/mtxny/ibms/datepicker/PickerView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private setCanScroll()V
    .locals 4

    .line 246
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mYearUnits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanScroll(Z)V

    .line 247
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mMonthUnits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v3, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanScroll(Z)V

    .line 248
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDayUnits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v3, :cond_2

    const/4 v2, 0x1

    :cond_2
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanScroll(Z)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 143
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09033e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 148
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mCallback:Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;

    if-eqz p1, :cond_1

    .line 149
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker$Callback;->onTimeSelected(J)V

    .line 154
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 155
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_2
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 529
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 530
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 531
    iput-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    .line 533
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/datepicker/PickerView;->onDestroy()V

    .line 534
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/datepicker/PickerView;->onDestroy()V

    .line 535
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/datepicker/PickerView;->onDestroy()V

    :cond_0
    return-void
.end method

.method public onSelect(Landroid/view/View;Ljava/lang/String;)V
    .locals 5

    if-eqz p1, :cond_1

    .line 161
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 165
    :cond_0
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 170
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-wide/16 v0, 0x64

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 172
    :pswitch_0
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {p1, v2, p2}, Ljava/util/Calendar;->set(II)V

    .line 173
    invoke-direct {p0, v2, v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->linkageMonthUnit(ZJ)V

    goto :goto_0

    .line 178
    :pswitch_1
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Ljava/util/Calendar;->get(I)I

    move-result p1

    add-int/2addr p1, v2

    .line 179
    iget-object v4, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    sub-int/2addr p2, p1

    invoke-virtual {v4, v3, p2}, Ljava/util/Calendar;->add(II)V

    .line 180
    invoke-direct {p0, v2, v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->linkageDayUnit(ZJ)V

    goto :goto_0

    .line 184
    :pswitch_2
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v3, 0x5

    invoke-virtual {p1, v3, p2}, Ljava/util/Calendar;->set(II)V

    .line 185
    invoke-direct {p0, v2, v0, v1}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->linkageHourUnit(ZJ)V

    :catchall_0
    :cond_1
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0900f1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setCanShowAnim(Z)V
    .locals 1

    .line 517
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->canShow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 519
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanShowAnim(Z)V

    .line 520
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanShowAnim(Z)V

    .line 521
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanShowAnim(Z)V

    return-void
.end method

.method public setCanShowPreciseTime(Z)V
    .locals 5

    .line 479
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->canShow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    new-array v0, v0, [Ljava/lang/Integer;

    .line 482
    invoke-direct {p0, v0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->initScrollUnit([Ljava/lang/Integer;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Integer;

    const/4 v3, 0x1

    .line 485
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    invoke-direct {p0, v2}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->initScrollUnit([Ljava/lang/Integer;)V

    .line 488
    :goto_0
    iput-boolean p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mCanShowPreciseTime:Z

    return-void
.end method

.method public setCancelable(Z)V
    .locals 1

    .line 470
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->canShow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 472
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setCancelable(Z)V

    return-void
.end method

.method public setScrollLoop(Z)V
    .locals 1

    .line 505
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->canShow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 507
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanScrollLoop(Z)V

    .line 508
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvMonth:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanScrollLoop(Z)V

    .line 509
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvDay:Lcom/mtxny/ibms/datepicker/PickerView;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/datepicker/PickerView;->setCanScrollLoop(Z)V

    return-void
.end method

.method public setSelectedTime(JZ)Z
    .locals 3

    .line 447
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->canShow()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 449
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-gez v2, :cond_1

    .line 450
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginTime:Ljava/util/Calendar;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    goto :goto_0

    .line 451
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndTime:Ljava/util/Calendar;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    .line 452
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndTime:Ljava/util/Calendar;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    .line 454
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 456
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mYearUnits:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 457
    iget p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginYear:I

    :goto_1
    iget p2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mEndYear:I

    if-gt p1, p2, :cond_3

    .line 458
    iget-object p2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mYearUnits:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 460
    :cond_3
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object p2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mYearUnits:Ljava/util/List;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/datepicker/PickerView;->setDataList(Ljava/util/List;)V

    .line 461
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mDpvYear:Lcom/mtxny/ibms/datepicker/PickerView;

    iget-object p2, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mSelectedTime:Ljava/util/Calendar;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/util/Calendar;->get(I)I

    move-result p2

    iget v1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mBeginYear:I

    sub-int/2addr p2, v1

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/datepicker/PickerView;->setSelected(I)V

    if-eqz p3, :cond_4

    const-wide/16 p1, 0x64

    goto :goto_2

    :cond_4
    const-wide/16 p1, 0x0

    .line 462
    :goto_2
    invoke-direct {p0, p3, p1, p2}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->linkageMonthUnit(ZJ)V

    return v0
.end method

.method public setSelectedTime(Ljava/lang/String;Z)Z
    .locals 2

    .line 422
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->canShow()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mCanShowPreciseTime:Z

    .line 423
    invoke-static {p1, v0}, Lcom/mtxny/ibms/datepicker/DateFormatUtils;->str2Long(Ljava/lang/String;Z)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1, p2}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setSelectedTime(JZ)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public show(J)V
    .locals 1

    .line 432
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->canShow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 434
    invoke-virtual {p0, p1, p2, v0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setSelectedTime(JZ)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 435
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method public show(Ljava/lang/String;)V
    .locals 1

    .line 402
    invoke-direct {p0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->canShow()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 405
    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->setSelectedTime(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 406
    iget-object p1, p0, Lcom/mtxny/ibms/datepicker/CustomDatePicker;->mPickerDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    :goto_0
    return-void
.end method
