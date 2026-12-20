.class public final Lorg/vtlite/reborn/id64/NativeRowHost;
.super Ljava/lang/Object;
.source "NativeRowHost.java"


# static fields
.field private static rebornReportedMask:I


# instance fields
.field private active:Z

.field private bottom:I

.field private boundRow:Lorg/vtlite/reborn/id64/DialogPageModel$Row;

.field private disabled:Z

.field private end:I

.field private focusability:I

.field private minHeight:I

.field private nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

.field private oldViews:[Landroid/view/View;

.field private oldVisibility:[I

.field private final owner:Landroid/widget/LinearLayout;

.field private start:I

.field private top:I


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "owner"
        }
    .end annotation

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    return-void
.end method

.method private activate()V
    .registers 7

    .line 68
    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingStart()I

    move-result v0

    iput v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->start:I

    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v0

    iput v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->top:I

    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingEnd()I

    move-result v0

    iput v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->end:I

    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v0

    iput v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->bottom:I

    .line 69
    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMinimumHeight()I

    move-result v0

    iput v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->minHeight:I

    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getDescendantFocusability()I

    move-result v0

    iput v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->focusability:I

    .line 70
    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldVisibility:[I

    .line 71
    const/4 v0, 0x0

    move v1, v0

    :goto_43
    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    array-length v2, v2

    if-ge v1, v2, :cond_61

    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    iget-object v3, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    aput-object v3, v2, v1

    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldVisibility:[I

    iget-object v3, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_43

    .line 72
    :cond_61
    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->active:Z

    .line 73
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    array-length v2, v1

    move v3, v0

    :goto_68
    if-ge v3, v2, :cond_78

    aget-object v4, v1, v3

    iget-object v5, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    if-eq v4, v5, :cond_75

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_75
    add-int/lit8 v3, v3, 0x1

    goto :goto_68

    .line 74
    :cond_78
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 75
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    const/high16 v2, 0x60000

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 76
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    invoke-virtual {v1, v0}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->setVisibility(I)V

    .line 77
    return-void
.end method

.method private static body(Landroid/content/Context;Lorg/vtlite/reborn/id64/DialogPageModel$Row;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 15
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "context",
            "r",
            "attachment"
        }
    .end annotation

    move-object v11, p0

    .line 41
    iget-object v0, p1, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->preview:Ljava/lang/String;

    invoke-static {v0}, Lorg/vtlite/reborn/id64/CP525ListAdapter;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 42
    iget-object v1, p1, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->rebornDetails:Lorg/vtlite/reborn/id64/NativeRowDetails;

    .line 43
    if-nez v1, :cond_c

    return-object v0

    .line 44
    :cond_c
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v3, v1, Lorg/vtlite/reborn/id64/NativeRowDetails;->outgoing:Ljava/lang/Boolean;

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const v2, 0x7f121407

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x0

    :goto_1f
    move-object v7, p0

    .line 45
    iget-object v2, v1, Lorg/vtlite/reborn/id64/NativeRowDetails;->sender:Ljava/lang/String;

    iget-object v3, v1, Lorg/vtlite/reborn/id64/NativeRowDetails;->outgoing:Ljava/lang/Boolean;

    iget-boolean v4, v1, Lorg/vtlite/reborn/id64/NativeRowDetails;->ordinary:Z

    iget-object p0, p1, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->peer:Lorg/vtlite/reborn/id64/LosslessResponseShadow$Key;

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz p0, :cond_36

    iget-object p0, p1, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->peer:Lorg/vtlite/reborn/id64/LosslessResponseShadow$Key;

    iget-object p0, p0, Lorg/vtlite/reborn/id64/LosslessResponseShadow$Key;->kind:Lorg/vtlite/reborn/id64/LosslessResponseShadow$Kind;

    sget-object p1, Lorg/vtlite/reborn/id64/LosslessResponseShadow$Kind;->CHAT:Lorg/vtlite/reborn/id64/LosslessResponseShadow$Kind;

    if-ne p0, p1, :cond_36

    move v5, v9

    goto :goto_37

    :cond_36
    move v5, v10

    :goto_37
    iget-object v6, v1, Lorg/vtlite/reborn/id64/NativeRowDetails;->groupChannel:Ljava/lang/Boolean;

    if-nez v0, :cond_40

    if-eqz p2, :cond_3e

    goto :goto_40

    :cond_3e
    move v8, v10

    goto :goto_41

    :cond_40
    :goto_40
    move v8, v9

    :goto_41
    invoke-static/range {v2 .. v8}, Lorg/vtlite/reborn/id64/NativePrefix;->select(Ljava/lang/String;Ljava/lang/Boolean;ZZLjava/lang/Boolean;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    .line 48
    if-nez p0, :cond_48

    return-object v0

    .line 49
    :cond_48
    new-instance p1, Landroid/text/SpannableStringBuilder;

    invoke-direct {p1, p0}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 50
    const-string p2, ": "

    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 51
    if-eqz v0, :cond_57

    invoke-virtual {p1, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 52
    :cond_57
    move-object p2, v11

    const v0, 0x7f04059e

    invoke-static {p2, v0}, Lcom/vk/core/util/ContextExtKt;->h(Landroid/content/Context;I)I

    move-result p2

    .line 53
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr p0, v9

    invoke-static {p1, p2, v10, p0}, Lcom/vk/extensions/SpannableExt;->b(Landroid/text/SpannableStringBuilder;III)Landroid/text/SpannableStringBuilder;

    move-result-object p0

    return-object p0
.end method

.method private discard(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "clearFirst"
        }
    .end annotation

    .line 86
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->disabled:Z

    .line 87
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->boundRow:Lorg/vtlite/reborn/id64/DialogPageModel$Row;

    .line 88
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    if-eqz v1, :cond_28

    .line 89
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->setVisibility(I)V

    .line 90
    invoke-direct {p0}, Lorg/vtlite/reborn/id64/NativeRowHost;->restore()V

    .line 91
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    iput-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    .line 92
    if-eqz p1, :cond_22

    .line 93
    :try_start_1a
    invoke-virtual {v1}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->rebornClearPresentation()V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_1d} :catch_20
    .catch Ljava/lang/LinkageError; {:try_start_1a .. :try_end_1d} :catch_1e

    .line 94
    :goto_1d
    goto :goto_22

    :catch_1e
    move-exception p1

    goto :goto_1d

    :catch_20
    move-exception p1

    goto :goto_1d

    .line 96
    :cond_22
    :goto_22
    iget-object p1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 97
    goto :goto_2b

    :cond_28
    invoke-direct {p0}, Lorg/vtlite/reborn/id64/NativeRowHost;->restore()V

    .line 98
    :goto_2b
    return-void
.end method

.method static fallbackPreview(Landroid/content/Context;Lorg/vtlite/reborn/id64/DialogPageModel$Row;)Ljava/lang/CharSequence;
    .registers 6

    :try_start_0
    iget-object v0, p1, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->rebornDetails:Lorg/vtlite/reborn/id64/NativeRowDetails;

    invoke-static {p0, v0}, Lorg/vtlite/reborn/id64/NativeRowHost;->safeLabel(Landroid/content/Context;Lorg/vtlite/reborn/id64/NativeRowDetails;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lorg/vtlite/reborn/id64/NativeRowHost;->safeBody(Landroid/content/Context;Lorg/vtlite/reborn/id64/DialogPageModel$Row;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v0, :cond_35

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_35

    if-eqz v1, :cond_34

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-eqz v2, :cond_34

    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-direct {v2, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_30
    invoke-virtual {v2, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    return-object v2

    :cond_34
    return-object v0
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_35} :catch_36
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_35} :catch_36

    :cond_35
    return-object v1

    :catch_36
    move-exception v1

    const/16 v0, 0xb

    invoke-static {v0, v1}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    iget-object v0, p1, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->preview:Ljava/lang/String;

    invoke-static {v0}, Lorg/vtlite/reborn/id64/CP525ListAdapter;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static label(Landroid/content/Context;Lorg/vtlite/reborn/id64/NativeRowDetails;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "d"
        }
    .end annotation

    .line 27
    if-eqz p1, :cond_a1

    iget-object v0, p1, Lorg/vtlite/reborn/id64/NativeRowDetails;->attachmentCount:Ljava/lang/Integer;

    if-eqz v0, :cond_a1

    iget-object v0, p1, Lorg/vtlite/reborn/id64/NativeRowDetails;->attachmentCount:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_10

    goto/16 :goto_a1

    .line 28
    :cond_10
    nop

    .line 29
    iget-object v0, p1, Lorg/vtlite/reborn/id64/NativeRowDetails;->attachmentKind:Ljava/lang/String;

    .line 30
    const-string v1, "PHOTO"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const v0, 0x7f121344

    const v1, 0x7f1000f6

    goto :goto_82

    .line 31
    :cond_22
    const-string v1, "VIDEO"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    const v0, 0x7f121369

    const v1, 0x7f1000ff

    goto :goto_82

    .line 32
    :cond_31
    const-string v1, "AUDIO"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    const v0, 0x7f1212bf

    const v1, 0x7f1000e1

    goto :goto_82

    .line 33
    :cond_40
    const-string v1, "DOCUMENT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    const v0, 0x7f1212d3

    const v1, 0x7f1000e4

    goto :goto_82

    .line 34
    :cond_4f
    const-string v1, "STICKER"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    const v0, 0x7f121362

    const v1, 0x7f1000fd

    goto :goto_82

    .line 35
    :cond_5e
    const-string v1, "VOICE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6d

    const v0, 0x7f1212c2

    const v1, 0x7f1000e2

    goto :goto_82

    .line 36
    :cond_6d
    const-string v1, "LINK"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    const v0, 0x7f121309

    const v1, 0x7f1000ef

    goto :goto_82

    :cond_7c
    const v0, 0x7f1212bc

    const v1, 0x7f1000e0

    .line 37
    :goto_82
    iget-object p1, p1, Lorg/vtlite/reborn/id64/NativeRowDetails;->attachmentCount:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 38
    const/4 v2, 0x1

    if-ne p1, v2, :cond_90

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_a0

    :cond_90
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, p1, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_a0
    return-object p0

    .line 27
    :cond_a1
    :goto_a1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static muted(Lorg/vtlite/reborn/id64/NativeRowDetails;)Z
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 64
    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowDetails;->disabledForever:Ljava/lang/Boolean;

    if-nez v1, :cond_8

    goto :goto_1c

    .line 65
    :cond_8
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowDetails;->disabledForever:Ljava/lang/Boolean;

    iget-object p0, p0, Lorg/vtlite/reborn/id64/NativeRowDetails;->disabledUntil:Ljava/lang/Long;

    sget-object v2, Lcom/vk/core/network/TimeProvider;->f:Lcom/vk/core/network/TimeProvider;

    invoke-virtual {v2}, Lcom/vk/core/network/TimeProvider;->b()J

    move-result-wide v2

    invoke-static {v1, p0, v2, v3}, Lorg/vtlite/reborn/id64/NativeRowScalars;->mute(Ljava/lang/Boolean;Ljava/lang/Long;J)Lorg/vtlite/reborn/id64/NativeRowScalars$Mute;

    move-result-object p0

    sget-object v1, Lorg/vtlite/reborn/id64/NativeRowScalars$Mute;->MUTED:Lorg/vtlite/reborn/id64/NativeRowScalars$Mute;

    if-ne p0, v1, :cond_1b

    const/4 v0, 0x1

    :cond_1b
    return v0

    .line 64
    :cond_1c
    :goto_1c
    return v0
.end method

.method private static report(ILjava/lang/Throwable;)V
    .registers 7

    if-ltz p0, :cond_84

    const/16 v0, 0xb

    if-gt p0, v0, :cond_84

    :try_start_6
    const/16 v3, 0x0

    const-string v1, " outcome=ok"

    if-nez p1, :cond_15

    const/16 v2, 0x9

    if-ne p0, v2, :cond_61

    const/16 v3, 0x1

    const-string v1, " outcome=wrong_layout"

    goto :goto_61

    :cond_15
    instance-of v2, p1, Ljava/lang/VerifyError;

    const/16 v3, 0x2

    const-string v1, " outcome=verify"

    if-nez v2, :cond_61

    instance-of v2, p1, Ljava/lang/NoSuchMethodError;

    const/16 v3, 0x3

    const-string v1, " outcome=no_method"

    if-nez v2, :cond_61

    instance-of v2, p1, Ljava/lang/IllegalAccessError;

    const/16 v3, 0x4

    const-string v1, " outcome=access"

    if-nez v2, :cond_61

    instance-of v2, p1, Ljava/lang/LinkageError;

    const/16 v3, 0x5

    const-string v1, " outcome=linkage"

    if-nez v2, :cond_61

    instance-of v2, p1, Landroid/view/InflateException;

    const/16 v3, 0x6

    const-string v1, " outcome=inflate"

    if-nez v2, :cond_61

    instance-of v2, p1, Landroid/content/res/Resources$NotFoundException;

    const/16 v3, 0x7

    const-string v1, " outcome=resource"

    if-nez v2, :cond_61

    instance-of v2, p1, Ljava/lang/NullPointerException;

    const/16 v3, 0x8

    const-string v1, " outcome=null"

    if-nez v2, :cond_61

    instance-of v2, p1, Ljava/lang/ClassCastException;

    const/16 v3, 0x9

    const-string v1, " outcome=cast"

    if-nez v2, :cond_61

    instance-of v2, p1, Ljava/lang/IllegalArgumentException;

    const/16 v3, 0xa

    const-string v1, " outcome=argument"

    if-nez v2, :cond_61

    const/16 v3, 0xb

    const-string v1, " outcome=runtime"

    :cond_61
    :goto_61
    invoke-static {p0, v3}, Lorg/vtlite/reborn/diagnostics/DiagnosticUi;->rebornDialogRow(II)V

    const/4 v0, 0x1

    shl-int/2addr v0, p0

    sget v2, Lorg/vtlite/reborn/id64/NativeRowHost;->rebornReportedMask:I

    and-int v4, v2, v0

    if-nez v4, :cond_84

    or-int/2addr v2, v0

    sput v2, Lorg/vtlite/reborn/id64/NativeRowHost;->rebornReportedMask:I

    const-string v0, "stage="

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "RebornDialogUI"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_82
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_82} :catch_83
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_82} :catch_83

    goto :goto_84

    :catch_83
    move-exception v0

    :cond_84
    :goto_84
    return-void
.end method

.method private restore()V
    .registers 7

    .line 79
    iget-boolean v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->active:Z

    if-nez v0, :cond_5

    return-void

    .line 80
    :cond_5
    const/4 v0, 0x0

    move v1, v0

    :goto_7
    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    array-length v2, v2

    if-ge v1, v2, :cond_22

    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    aget-object v2, v2, v1

    iget-object v3, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    if-eq v2, v3, :cond_1f

    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    aget-object v2, v2, v1

    iget-object v3, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldVisibility:[I

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 81
    :cond_22
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    iget v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->start:I

    iget v3, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->top:I

    iget v4, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->end:I

    iget v5, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->bottom:I

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPaddingRelative(IIII)V

    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    iget v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->minHeight:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 82
    iget-object v1, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    iget v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->focusability:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setDescendantFocusability(I)V

    .line 83
    iput-boolean v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->active:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldViews:[Landroid/view/View;

    iput-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->oldVisibility:[I

    .line 84
    return-void
.end method

.method private static safeBody(Landroid/content/Context;Lorg/vtlite/reborn/id64/DialogPageModel$Row;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 5

    :try_start_0
    invoke-static {p0, p1, p2}, Lorg/vtlite/reborn/id64/NativeRowHost;->body(Landroid/content/Context;Lorg/vtlite/reborn/id64/DialogPageModel$Row;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v1

    const/4 v0, 0x2

    invoke-static {v0, v1}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    iget-object v0, p1, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->preview:Ljava/lang/String;

    invoke-static {v0}, Lorg/vtlite/reborn/id64/CP525ListAdapter;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static safeImage(Lorg/vtlite/reborn/id64/DialogPageModel$Row;)Lcom/vk/im/engine/models/ImageList;
    .registers 5

    :try_start_0
    iget-object v0, p0, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->cp579Avatar:Ljava/lang/String;

    invoke-static {v0}, Lorg/vtlite/reborn/id64/CP579Avatar;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a

    new-instance v1, Lcom/vk/im/engine/models/Image;

    const/16 v2, 0x64

    invoke-direct {v1, v2, v2, v0}, Lcom/vk/im/engine/models/Image;-><init>(IILjava/lang/String;)V

    new-instance v3, Lcom/vk/im/engine/models/ImageList;

    invoke-direct {v3, v1}, Lcom/vk/im/engine/models/ImageList;-><init>(Lcom/vk/im/engine/models/Image;)V
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_14} :catch_15
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_14} :catch_15

    return-object v3

    :catch_15
    move-exception v1

    const/4 v0, 0x5

    invoke-static {v0, v1}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    :cond_1a
    const/4 v0, 0x0

    return-object v0
.end method

.method private static safeLabel(Landroid/content/Context;Lorg/vtlite/reborn/id64/NativeRowDetails;)Ljava/lang/String;
    .registers 4

    :try_start_0
    invoke-static {p0, p1}, Lorg/vtlite/reborn/id64/NativeRowHost;->label(Landroid/content/Context;Lorg/vtlite/reborn/id64/NativeRowDetails;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v1

    const/4 v0, 0x1

    invoke-static {v0, v1}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static safeMuted(Lorg/vtlite/reborn/id64/NativeRowDetails;)Z
    .registers 3

    :try_start_0
    invoke-static {p0}, Lorg/vtlite/reborn/id64/NativeRowHost;->muted(Lorg/vtlite/reborn/id64/NativeRowDetails;)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    :catch_5
    move-exception v1

    const/4 v0, 0x4

    invoke-static {v0, v1}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    const/4 v0, 0x0

    return v0
.end method

.method private static safeTime(Landroid/content/Context;Ljava/lang/Long;)Ljava/lang/String;
    .registers 4

    :try_start_0
    invoke-static {p0, p1}, Lorg/vtlite/reborn/id64/NativeRowHost;->time(Landroid/content/Context;Ljava/lang/Long;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v1

    const/4 v0, 0x3

    invoke-static {v0, v1}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    const-string v0, ""

    return-object v0
.end method

.method private static time(Landroid/content/Context;Ljava/lang/Long;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "seconds"
        }
    .end annotation

    .line 56
    invoke-static {p1}, Lorg/vtlite/reborn/id64/NativeRowScalars;->timeMillis(Ljava/lang/Long;)Ljava/lang/Long;

    move-result-object p1

    .line 57
    if-nez p1, :cond_9

    const-string p0, ""

    return-object p0

    .line 58
    :cond_9
    new-instance v0, Lcom/vk/im/ui/formatters/DialogTimeFormatter;

    invoke-direct {v0, p0}, Lcom/vk/im/ui/formatters/DialogTimeFormatter;-><init>(Landroid/content/Context;)V

    .line 59
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    .line 60
    const v2, 0x7f0402ec

    invoke-static {p0, v2}, Lcom/vk/core/util/ContextExtKt;->g(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_24

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    invoke-virtual {v0, p0, p1, v1}, Lcom/vk/im/ui/formatters/DialogTimeFormatter;->b(JLjava/lang/StringBuffer;)V

    goto :goto_2b

    :cond_24
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    invoke-virtual {v0, p0, p1, v1}, Lcom/vk/im/ui/formatters/DialogTimeFormatter;->a(JLjava/lang/StringBuffer;)V

    .line 61
    :goto_2b
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public clear()V
    .registers 3

    .line 101
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->boundRow:Lorg/vtlite/reborn/id64/DialogPageModel$Row;

    .line 102
    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    if-nez v0, :cond_8

    return-void

    .line 103
    :cond_8
    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->setVisibility(I)V

    .line 104
    invoke-direct {p0}, Lorg/vtlite/reborn/id64/NativeRowHost;->restore()V

    .line 105
    :try_start_12
    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    invoke-virtual {v0}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->rebornClearPresentation()V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_17} :catch_1a
    .catch Ljava/lang/LinkageError; {:try_start_12 .. :try_end_17} :catch_18

    .line 106
    goto :goto_24

    :catch_18
    move-exception v0

    goto :goto_1b

    :catch_1a
    move-exception v0

    :goto_1b
    const/16 v1, 0xa

    invoke-static {v1, v0}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/vtlite/reborn/id64/NativeRowHost;->discard(Z)V

    .line 107
    :goto_24
    return-void
.end method

.method public refreshTime(Lorg/vtlite/reborn/id64/DialogPageModel$Row;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "row"
        }
    .end annotation

    .line 110
    iget-boolean v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->active:Z

    if-eqz v0, :cond_2f

    iget-boolean v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->disabled:Z

    if-nez v0, :cond_2f

    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    if-eqz v0, :cond_2f

    if-eqz p1, :cond_2f

    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->boundRow:Lorg/vtlite/reborn/id64/DialogPageModel$Row;

    if-eq p1, v0, :cond_13

    goto :goto_2f

    .line 112
    :cond_13
    :try_start_13
    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p1, p1, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->date:Ljava/lang/Long;

    invoke-static {v0, p1}, Lorg/vtlite/reborn/id64/NativeRowHost;->time(Landroid/content/Context;Ljava/lang/Long;)Ljava/lang/String;

    move-result-object p1

    .line 113
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    iget-object v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    invoke-virtual {v0, p1}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->setTime(Ljava/lang/CharSequence;)V
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_2a} :catch_2d
    .catch Ljava/lang/LinkageError; {:try_start_13 .. :try_end_2a} :catch_2b

    .line 116
    :cond_2a
    goto :goto_2e

    .line 114
    :catch_2b
    move-exception p1

    goto :goto_2e

    :catch_2d
    move-exception p1

    .line 117
    :goto_2e
    return-void

    .line 110
    :cond_2f
    :goto_2f
    return-void
.end method

.method public tryBind(Ljava/lang/String;Lorg/vtlite/reborn/id64/DialogPageModel$Row;)Z
    .registers 16
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "title",
            "row"
        }
    .end annotation

    .line 119
    iget-boolean v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->active:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lorg/vtlite/reborn/id64/NativeRowHost;->clear()V

    .line 120
    :cond_7
    iget-boolean v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->disabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_94

    if-nez p2, :cond_10

    goto/16 :goto_94

    .line 122
    :cond_10
    const/4 v0, 0x1

    const/4 v12, 0x6

    :try_start_12
    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 123
    iget-object v3, p2, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->rebornDetails:Lorg/vtlite/reborn/id64/NativeRowDetails;

    invoke-static {v2, v3}, Lorg/vtlite/reborn/id64/NativeRowHost;->safeLabel(Landroid/content/Context;Lorg/vtlite/reborn/id64/NativeRowDetails;)Ljava/lang/String;

    move-result-object v7

    .line 124
    invoke-static {v2, p2, v7}, Lorg/vtlite/reborn/id64/NativeRowHost;->safeBody(Landroid/content/Context;Lorg/vtlite/reborn/id64/DialogPageModel$Row;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 125
    iget-object v3, p2, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->date:Ljava/lang/Long;

    invoke-static {v2, v3}, Lorg/vtlite/reborn/id64/NativeRowHost;->safeTime(Landroid/content/Context;Ljava/lang/Long;)Ljava/lang/String;

    move-result-object v8

    iget-object v3, p2, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->unreadCount:Ljava/lang/Long;

    invoke-static {v3}, Lorg/vtlite/reborn/id64/NativeRowScalars;->unreadBadge(Ljava/lang/Long;)Ljava/lang/String;

    move-result-object v9

    .line 126
    iget-object v3, p2, Lorg/vtlite/reborn/id64/DialogPageModel$Row;->rebornDetails:Lorg/vtlite/reborn/id64/NativeRowDetails;

    invoke-static {v3}, Lorg/vtlite/reborn/id64/NativeRowHost;->safeMuted(Lorg/vtlite/reborn/id64/NativeRowDetails;)Z

    move-result v10

    invoke-static {p2}, Lorg/vtlite/reborn/id64/NativeRowHost;->safeImage(Lorg/vtlite/reborn/id64/DialogPageModel$Row;)Lcom/vk/im/engine/models/ImageList;

    move-result-object v11

    .line 129
    iget-object v3, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    if-nez v3, :cond_77

    .line 130
    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    iget-object v3, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    const v4, 0x7f0d0637

    invoke-virtual {v2, v4, v3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 131
    instance-of v3, v2, Lcom/vk/im/ui/views/dialogs/DialogItemView;

    if-nez v3, :cond_56

    const/16 v12, 0x9

    const/4 v2, 0x0

    invoke-static {v12, v2}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    iput-boolean v0, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->disabled:Z

    return v1

    .line 132
    :cond_56
    check-cast v2, Lcom/vk/im/ui/views/dialogs/DialogItemView;

    iput-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    .line 133
    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->setVisibility(I)V

    .line 134
    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    invoke-virtual {v2, v1}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->setClickable(Z)V

    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    invoke-virtual {v2, v1}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->setFocusable(Z)V

    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    invoke-virtual {v2, v1}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->setLongClickable(Z)V

    .line 135
    iget-object v2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->owner:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 137
    :cond_77
    const/4 v12, 0x7

    iget-object v4, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->nativeView:Lcom/vk/im/ui/views/dialogs/DialogItemView;

    move-object v5, p1

    invoke-virtual/range {v4 .. v11}, Lcom/vk/im/ui/views/dialogs/DialogItemView;->rebornBindPresentation(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZLcom/vk/im/engine/models/ImageList;)V

    const/16 v12, 0x8

    .line 138
    invoke-direct {p0}, Lorg/vtlite/reborn/id64/NativeRowHost;->activate()V

    .line 139
    iput-object p2, p0, Lorg/vtlite/reborn/id64/NativeRowHost;->boundRow:Lorg/vtlite/reborn/id64/DialogPageModel$Row;

    const/4 v12, 0x0

    invoke-static {v12, v1}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_89} :catch_8c
    .catch Ljava/lang/LinkageError; {:try_start_12 .. :try_end_89} :catch_8a

    .line 140
    return v0

    .line 141
    :catch_8a
    move-exception p1

    goto :goto_8d

    :catch_8c
    move-exception p1

    .line 142
    :goto_8d
    invoke-static {v12, p1}, Lorg/vtlite/reborn/id64/NativeRowHost;->report(ILjava/lang/Throwable;)V

    invoke-direct {p0, v0}, Lorg/vtlite/reborn/id64/NativeRowHost;->discard(Z)V

    return v1

    .line 120
    :cond_94
    :goto_94
    return v1
.end method
