unit FluiLabel4D;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  Winapi.ShellAPI,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.TypInfo,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.ExtCtrls,
  Vcl.Clipbrd,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ;

const
  WM_FLUI_THEME_CHANGED = WM_USER + 750;

  // Paleta FLUI padrão (BGR $00BBGGRR)
  FLUI_LABEL_WHITE      = $00FFFFFF; // #FFFFFF
  FLUI_LABEL_ZINC_50    = $00FAFAFA; // #FAFAFA
  FLUI_LABEL_ZINC_100   = $00F5F4F4; // #F4F4F5
  FLUI_LABEL_ZINC_200   = $00E7E4E4; // #E4E4E7
  FLUI_LABEL_ZINC_400   = $00AAA1A1; // #A1A1AA
  FLUI_LABEL_ZINC_500   = $007A7171; // #71717A
  FLUI_LABEL_ZINC_700   = $00463F3F; // #3F3F46
  FLUI_LABEL_ZINC_800   = $002A2727; // #27272A
  FLUI_LABEL_ZINC_900   = $001B1818; // #18181B
  FLUI_LABEL_ZINC_950   = $000B0909; // #09090B

  FLUI_LABEL_BLUE_600   = $00EB6325; // #2563EB
  FLUI_LABEL_BLUE_700   = $00D84E1D; // #1D4ED8
  FLUI_LABEL_BLUE_400   = $00FAA560; // #60A5FA
  FLUI_LABEL_VIOLET_600 = $00ED3A7C; // #7C3AED
  FLUI_LABEL_SUCCESS    = $00699605; // #059669
  FLUI_LABEL_WARNING    = $000677D9; // #D97706
  FLUI_LABEL_DANGER     = $002626DC; // #DC2626

type
  TFluiLabelVariant = (
    lvBody,
    lvHeading,
    lvSubheading,
    lvSubtitle,
    lvMuted,
    lvCaption,
    lvPrimary,
    lvSuccess,
    lvWarning,
    lvDanger,
    lvLink,
    lvBadge,
    lvCode,
    lvGradient
  );

  TFluiLabelGlyph = (
    lgNone,
    lgInfo,
    lgCheck,
    lgWarning,
    lgError,
    lgSparkles,
    lgLink,
    lgLock,
    lgTag,
    lgClock
  );

  TFluiLabelTransform = (
    ltNone,
    ltUpperCase,
    ltLowerCase,
    ltTitleCase
  );

  TFluiLabel = class(TCustomControl)
  private
    FVariant: TFluiLabelVariant;
    FAutoTheme: Boolean;
    FTransparent: Boolean;
    FAutoSize: Boolean;
    FAlignment: TAlignment;
    FVerticalAlignment: TVerticalAlignment;
    FWordWrap: Boolean;
    FEllipsis: Boolean;
    FTextTransform: TFluiLabelTransform;

    FTextColor: TColor;
    FBackgroundColor: TColor;
    FBorderColor: TColor;
    FBadgeColor: TColor;
    FGradientColorStart: TColor;
    FGradientColorEnd: TColor;
    FStatusDotColor: TColor;

    FRounding: Integer;
    FBorderWidth: Single;
    FPaddingX: Integer;
    FPaddingY: Integer;

    FRequiredIndicator: Boolean;
    FShowStatusDot: Boolean;
    FPrefixGlyph: TFluiLabelGlyph;
    FGlyphSize: Integer;
    FGlyphSpacing: Integer;

    FURL: string;
    FAutoOpenURL: Boolean;
    FHoverUnderline: Boolean;
    FCopyOnClick: Boolean;
    FCopiedFeedback: Boolean;
    FCopyTimer: TTimer;

    // Tokens recebidos do FluiTheme4D (via RTTI ou ApplyThemePreset)
    FThemeIsDark: Boolean;
    FThemeTextPrimary: TColor;
    FThemeTextSecondary: TColor;
    FThemeTextMuted: TColor;
    FThemePrimary: TColor;
    FThemePrimaryHover: TColor;
    FThemeSurface: TColor;
    FThemeSurfaceMuted: TColor;
    FThemeBorder: TColor;
    FThemeSuccess: TColor;
    FThemeWarning: TColor;
    FThemeDanger: TColor;
    FThemeFocusRing: TColor;

    FHovered: Boolean;
    FUpdatingAutoSize: Boolean;
    FOnCopied: TNotifyEvent;

    function IsBorderWidthStored: Boolean;
    procedure SetVariant(const Value: TFluiLabelVariant);
    procedure SetAutoTheme(const Value: Boolean);
    procedure SetTransparent(const Value: Boolean);
    procedure SetAutoSizeProp(const Value: Boolean);
    procedure SetAlignment(const Value: TAlignment);
    procedure SetVerticalAlignment(const Value: TVerticalAlignment);
    procedure SetWordWrap(const Value: Boolean);
    procedure SetEllipsis(const Value: Boolean);
    procedure SetTextTransform(const Value: TFluiLabelTransform);

    procedure SetTextColor(const Value: TColor);
    procedure SetBackgroundColor(const Value: TColor);
    procedure SetBorderColor(const Value: TColor);
    procedure SetBadgeColor(const Value: TColor);
    procedure SetGradientColorStart(const Value: TColor);
    procedure SetGradientColorEnd(const Value: TColor);
    procedure SetStatusDotColor(const Value: TColor);

    procedure SetRounding(const Value: Integer);
    procedure SetBorderWidth(const Value: Single);
    procedure SetPaddingX(const Value: Integer);
    procedure SetPaddingY(const Value: Integer);

    procedure SetRequiredIndicator(const Value: Boolean);
    procedure SetShowStatusDot(const Value: Boolean);
    procedure SetPrefixGlyph(const Value: TFluiLabelGlyph);
    procedure SetGlyphSize(const Value: Integer);
    procedure SetGlyphSpacing(const Value: Integer);

    procedure SetURL(const Value: string);
    procedure SetHoverUnderline(const Value: Boolean);
    procedure SetCopyOnClick(const Value: Boolean);

    procedure SetThemeIsDark(const Value: Boolean);
    procedure SetThemeTextPrimary(const Value: TColor);
    procedure SetThemeTextSecondary(const Value: TColor);
    procedure SetThemeTextMuted(const Value: TColor);
    procedure SetThemePrimary(const Value: TColor);
    procedure SetThemePrimaryHover(const Value: TColor);
    procedure SetThemeSurface(const Value: TColor);
    procedure SetThemeSurfaceMuted(const Value: TColor);
    procedure SetThemeBorder(const Value: TColor);
    procedure SetThemeSuccess(const Value: TColor);
    procedure SetThemeWarning(const Value: TColor);
    procedure SetThemeDanger(const Value: TColor);
    procedure SetThemeFocusRing(const Value: TColor);

    procedure CopyTimerTick(Sender: TObject);
    procedure ApplyVariantTypography;
    procedure UpdateCursorStyle;
    procedure UpdateAutoSizeBounds;

    function GetDisplayText: string;
    function GetParentSurfaceColor: TColor;
    function IsInteractive: Boolean;
    function UsesPillSurface: Boolean;
    function ResolveTextColor: TColor;
    function ResolveSurfaceColor(out AHasSurface: Boolean; out AAlpha: Byte): TColor;
    function ResolveBorderColor(out AHasBorder: Boolean; out AAlpha: Byte): TColor;
    function ResolveEffectiveFontName: string;
    function ResolveEffectiveFontSize: Single;
    function ResolveEffectiveFontStyle: Integer;
    function ColorToGDIP(AColor: TColor; AAlpha: Byte = 255): TGPColor;
    function CreateRoundedRectPath(const ARect: TGPRectF; ARadius: Single): TGPGraphicsPath;
    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    procedure DrawVectorGlyph(AGraphics: TGPGraphics; AGlyph: TFluiLabelGlyph;
      const ARect: TGPRectF; AColor: TColor; AAlpha: Byte);
  protected
    procedure Loaded; override;
    procedure Paint; override;
    procedure Click; override;
    procedure Resize; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure CMMouseEnter(var Message: TMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TMessage); message CM_MOUSELEAVE;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure WMFluiThemeChanged(var Message: TMessage); message WM_FLUI_THEME_CHANGED;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure ApplyThemePreset(ADark: Boolean);
    procedure ResetCustomColors;
    procedure CopyTextToClipboard;

    // Tokens de tema (preenchidos automaticamente via RTTI pelo FluiTheme4D)
    property ThemeIsDark: Boolean read FThemeIsDark write SetThemeIsDark;
    property ThemeTextPrimary: TColor read FThemeTextPrimary write SetThemeTextPrimary;
    property ThemeTextSecondary: TColor read FThemeTextSecondary write SetThemeTextSecondary;
    property ThemeTextMuted: TColor read FThemeTextMuted write SetThemeTextMuted;
    property ThemePrimary: TColor read FThemePrimary write SetThemePrimary;
    property ThemePrimaryHover: TColor read FThemePrimaryHover write SetThemePrimaryHover;
    property ThemeSurface: TColor read FThemeSurface write SetThemeSurface;
    property ThemeSurfaceMuted: TColor read FThemeSurfaceMuted write SetThemeSurfaceMuted;
    property ThemeBorder: TColor read FThemeBorder write SetThemeBorder;
    property ThemeSuccess: TColor read FThemeSuccess write SetThemeSuccess;
    property ThemeWarning: TColor read FThemeWarning write SetThemeWarning;
    property ThemeDanger: TColor read FThemeDanger write SetThemeDanger;
    property ThemeFocusRing: TColor read FThemeFocusRing write SetThemeFocusRing;
  published
    property Variant: TFluiLabelVariant read FVariant write SetVariant default lvBody;
    property AutoTheme: Boolean read FAutoTheme write SetAutoTheme default True;
    property Transparent: Boolean read FTransparent write SetTransparent default True;
    property AutoSize: Boolean read FAutoSize write SetAutoSizeProp default False;
    property Alignment: TAlignment read FAlignment write SetAlignment default taLeftJustify;
    property VerticalAlignment: TVerticalAlignment read FVerticalAlignment write SetVerticalAlignment default taVerticalCenter;
    property WordWrap: Boolean read FWordWrap write SetWordWrap default False;
    property Ellipsis: Boolean read FEllipsis write SetEllipsis default True;
    property TextTransform: TFluiLabelTransform read FTextTransform write SetTextTransform default ltNone;

    property TextColor: TColor read FTextColor write SetTextColor default clNone;
    property BackgroundColor: TColor read FBackgroundColor write SetBackgroundColor default clNone;
    property BorderColor: TColor read FBorderColor write SetBorderColor default clNone;
    property BadgeColor: TColor read FBadgeColor write SetBadgeColor default clNone;
    property GradientColorStart: TColor read FGradientColorStart write SetGradientColorStart default clNone;
    property GradientColorEnd: TColor read FGradientColorEnd write SetGradientColorEnd default clNone;
    property StatusDotColor: TColor read FStatusDotColor write SetStatusDotColor default clNone;

    property Rounding: Integer read FRounding write SetRounding default 8;
    property BorderWidth: Single read FBorderWidth write SetBorderWidth stored IsBorderWidthStored;
    property PaddingX: Integer read FPaddingX write SetPaddingX default 10;
    property PaddingY: Integer read FPaddingY write SetPaddingY default 4;

    property RequiredIndicator: Boolean read FRequiredIndicator write SetRequiredIndicator default False;
    property ShowStatusDot: Boolean read FShowStatusDot write SetShowStatusDot default False;
    property PrefixGlyph: TFluiLabelGlyph read FPrefixGlyph write SetPrefixGlyph default lgNone;
    property GlyphSize: Integer read FGlyphSize write SetGlyphSize default 14;
    property GlyphSpacing: Integer read FGlyphSpacing write SetGlyphSpacing default 6;

    property URL: string read FURL write SetURL;
    property AutoOpenURL: Boolean read FAutoOpenURL write FAutoOpenURL default True;
    property HoverUnderline: Boolean read FHoverUnderline write SetHoverUnderline default True;
    property CopyOnClick: Boolean read FCopyOnClick write SetCopyOnClick default False;

    property Align;
    property Anchors;
    property Caption;
    property Constraints;
    property Cursor;
    property Enabled;
    property Font;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default False;
    property Tag;
    property Visible;

    property OnClick;
    property OnCopied: TNotifyEvent read FOnCopied write FOnCopied;
    property OnContextPopup;
    property OnDblClick;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnResize;
  end;

procedure Register;

implementation

function ClampByte(AValue: Integer): Byte;
begin
  if AValue < 0 then
    Result := 0
  else if AValue > 255 then
    Result := 255
  else
    Result := Byte(AValue);
end;

function ToTitleCase(const AStr: string): string;
var
  I: Integer;
  LNewWord: Boolean;
  LCh: Char;
begin
  Result := LowerCase(AStr);
  LNewWord := True;
  for I := 1 to Length(Result) do
  begin
    LCh := Result[I];
    if CharInSet(LCh, [' ', #9, #10, #13, '-', '_', '/']) then
      LNewWord := True
    else if LNewWord then
    begin
      Result[I] := UpCase(LCh);
      LNewWord := False;
    end;
  end;
end;

{ TFluiLabel }

constructor TFluiLabel.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csDoubleClicks, csSetCaption] - [csOpaque];
  DoubleBuffered := True;
  ParentDoubleBuffered := False;
  ParentColor := False;
  TabStop := False;

  Font.Name := 'Segoe UI';
  Font.Size := 10;
  Font.Style := [];
  Font.Color := FLUI_LABEL_ZINC_900;

  FVariant := lvBody;
  FAutoTheme := True;
  FTransparent := True;
  FAutoSize := False;
  FAlignment := taLeftJustify;
  FVerticalAlignment := taVerticalCenter;
  FWordWrap := False;
  FEllipsis := True;
  FTextTransform := ltNone;

  FTextColor := clNone;
  FBackgroundColor := clNone;
  FBorderColor := clNone;
  FBadgeColor := clNone;
  FGradientColorStart := clNone;
  FGradientColorEnd := clNone;
  FStatusDotColor := clNone;

  FRounding := 8;
  FBorderWidth := 1.0;
  FPaddingX := 10;
  FPaddingY := 4;

  FRequiredIndicator := False;
  FShowStatusDot := False;
  FPrefixGlyph := lgNone;
  FGlyphSize := 14;
  FGlyphSpacing := 6;

  FURL := '';
  FAutoOpenURL := True;
  FHoverUnderline := True;
  FCopyOnClick := False;
  FCopiedFeedback := False;
  FCopyTimer := nil;

  // Defaults Light Theme
  FThemeIsDark := False;
  FThemeTextPrimary := FLUI_LABEL_ZINC_900;
  FThemeTextSecondary := FLUI_LABEL_ZINC_500;
  FThemeTextMuted := FLUI_LABEL_ZINC_400;
  FThemePrimary := FLUI_LABEL_BLUE_600;
  FThemePrimaryHover := FLUI_LABEL_BLUE_700;
  FThemeSurface := FLUI_LABEL_WHITE;
  FThemeSurfaceMuted := FLUI_LABEL_ZINC_100;
  FThemeBorder := FLUI_LABEL_ZINC_200;
  FThemeSuccess := FLUI_LABEL_SUCCESS;
  FThemeWarning := FLUI_LABEL_WARNING;
  FThemeDanger := FLUI_LABEL_DANGER;
  FThemeFocusRing := FLUI_LABEL_VIOLET_600;

  FHovered := False;
  FUpdatingAutoSize := False;

  Caption := 'FluiLabel';
  Width := 180;
  Height := 28;
end;

destructor TFluiLabel.Destroy;
begin
  FreeAndNil(FCopyTimer);
  inherited Destroy;
end;

procedure TFluiLabel.Loaded;
begin
  inherited Loaded;
  UpdateCursorStyle;
  if FAutoSize then
    UpdateAutoSizeBounds;
  Invalidate;
end;

function TFluiLabel.IsBorderWidthStored: Boolean;
begin
  Result := Abs(FBorderWidth - 1.0) > 0.01;
end;

procedure TFluiLabel.ApplyThemePreset(ADark: Boolean);
begin
  FThemeIsDark := ADark;
  if ADark then
  begin
    FThemeTextPrimary := FLUI_LABEL_ZINC_50;
    FThemeTextSecondary := FLUI_LABEL_ZINC_400;
    FThemeTextMuted := FLUI_LABEL_ZINC_500;
    FThemePrimary := FLUI_LABEL_BLUE_400;
    FThemePrimaryHover := FLUI_LABEL_BLUE_600;
    FThemeSurface := FLUI_LABEL_ZINC_900;
    FThemeSurfaceMuted := FLUI_LABEL_ZINC_800;
    FThemeBorder := FLUI_LABEL_ZINC_700;
    FThemeSuccess := $0081B910; // Emerald-500 brighter on dark
    FThemeWarning := $0024BFEE; // Amber-400 brighter on dark
    FThemeDanger := $007171F8;  // Red-400 brighter on dark
    FThemeFocusRing := $00FA8BA7;
  end
  else
  begin
    FThemeTextPrimary := FLUI_LABEL_ZINC_900;
    FThemeTextSecondary := FLUI_LABEL_ZINC_500;
    FThemeTextMuted := FLUI_LABEL_ZINC_400;
    FThemePrimary := FLUI_LABEL_BLUE_600;
    FThemePrimaryHover := FLUI_LABEL_BLUE_700;
    FThemeSurface := FLUI_LABEL_WHITE;
    FThemeSurfaceMuted := FLUI_LABEL_ZINC_100;
    FThemeBorder := FLUI_LABEL_ZINC_200;
    FThemeSuccess := FLUI_LABEL_SUCCESS;
    FThemeWarning := FLUI_LABEL_WARNING;
    FThemeDanger := FLUI_LABEL_DANGER;
    FThemeFocusRing := FLUI_LABEL_VIOLET_600;
  end;
  Invalidate;
end;

procedure TFluiLabel.ResetCustomColors;
begin
  FTextColor := clNone;
  FBackgroundColor := clNone;
  FBorderColor := clNone;
  FBadgeColor := clNone;
  FGradientColorStart := clNone;
  FGradientColorEnd := clNone;
  FStatusDotColor := clNone;
  Invalidate;
end;

procedure TFluiLabel.CopyTextToClipboard;
begin
  if Caption = '' then
    Exit;

  Clipboard.AsText := Caption;
  FCopiedFeedback := True;
  if not (csDesigning in ComponentState) then
  begin
    if FCopyTimer = nil then
    begin
      FCopyTimer := TTimer.Create(nil);
      FCopyTimer.Interval := 1400;
      FCopyTimer.OnTimer := CopyTimerTick;
    end;
    FCopyTimer.Enabled := False;
    FCopyTimer.Enabled := True;
  end;
  Invalidate;
  if Assigned(FOnCopied) then
    FOnCopied(Self);
end;

procedure TFluiLabel.CopyTimerTick(Sender: TObject);
begin
  if Assigned(FCopyTimer) then
    FCopyTimer.Enabled := False;
  FCopiedFeedback := False;
  Invalidate;
end;

procedure TFluiLabel.ApplyVariantTypography;
begin
  if csLoading in ComponentState then
    Exit;

  case FVariant of
    lvHeading:
      begin
        Font.Size := 16;
        Font.Style := [fsBold];
      end;
    lvSubheading:
      begin
        Font.Size := 12;
        Font.Style := [fsBold];
      end;
    lvSubtitle:
      begin
        Font.Size := 10;
        Font.Style := [];
      end;
    lvBody:
      begin
        Font.Size := 10;
        Font.Style := [];
      end;
    lvMuted:
      begin
        Font.Size := 9;
        Font.Style := [];
      end;
    lvCaption:
      begin
        Font.Size := 8;
        Font.Style := [fsBold];
      end;
    lvPrimary, lvSuccess, lvWarning, lvDanger:
      begin
        Font.Size := 10;
        Font.Style := [fsBold];
      end;
    lvLink:
      begin
        Font.Size := 10;
        Font.Style := [];
      end;
    lvBadge:
      begin
        Font.Size := 8;
        Font.Style := [fsBold];
      end;
    lvCode:
      begin
        Font.Size := 9;
        Font.Style := [];
      end;
    lvGradient:
      begin
        Font.Size := 16;
        Font.Style := [fsBold];
      end;
  end;
end;

procedure TFluiLabel.UpdateCursorStyle;
begin
  if IsInteractive and Enabled then
    Cursor := crHandPoint
  else
    Cursor := crDefault;
end;

function TFluiLabel.IsInteractive: Boolean;
begin
  Result := (FVariant = lvLink) or FCopyOnClick or (FURL <> '');
end;

function TFluiLabel.UsesPillSurface: Boolean;
begin
  Result := (FVariant in [lvBadge, lvCode]) or (not FTransparent) or (FBackgroundColor <> clNone);
end;

function TFluiLabel.GetDisplayText: string;
begin
  if FCopiedFeedback then
  begin
    Result := 'Copiado!';
    Exit;
  end;

  Result := Caption;
  case FTextTransform of
    ltUpperCase: Result := AnsiUpperCase(Result);
    ltLowerCase: Result := AnsiLowerCase(Result);
    ltTitleCase: Result := ToTitleCase(Result);
  end;
end;

function TFluiLabel.GetParentSurfaceColor: TColor;
var
  LParent: TWinControl;
  LProp: PPropInfo;
begin
  Result := FThemeSurface;
  LParent := Parent;
  if LParent = nil then
    Exit;

  LProp := GetPropInfo(LParent, 'CardColor');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(LParent, LProp));
    Exit;
  end;

  LProp := GetPropInfo(LParent, 'BackgroundColor');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(LParent, LProp));
    Exit;
  end;

  LProp := GetPropInfo(LParent, 'ContentColor');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(LParent, LProp));
    Exit;
  end;

  LProp := GetPropInfo(LParent, 'Color');
  if (LProp <> nil) and (LProp^.PropType^.Kind = tkInteger) then
  begin
    Result := TColor(GetOrdProp(LParent, LProp));
    Exit;
  end;

  Result := LParent.Brush.Color;
end;

function TFluiLabel.ResolveTextColor: TColor;
begin
  if FCopiedFeedback then
  begin
    Result := FThemeSuccess;
    Exit;
  end;

  if FTextColor <> clNone then
  begin
    Result := FTextColor;
    Exit;
  end;

  if not FAutoTheme then
  begin
    Result := Font.Color;
    Exit;
  end;

  case FVariant of
    lvHeading, lvSubheading, lvBody, lvCode:
      Result := FThemeTextPrimary;
    lvGradient:
      begin
        if FGradientColorStart <> clNone then
          Result := FGradientColorStart
        else
          Result := FThemePrimary;
      end;
    lvSubtitle:
      Result := FThemeTextSecondary;
    lvMuted, lvCaption:
      Result := FThemeTextMuted;
    lvPrimary:
      Result := FThemePrimary;
    lvSuccess:
      Result := FThemeSuccess;
    lvWarning:
      Result := FThemeWarning;
    lvDanger:
      Result := FThemeDanger;
    lvLink:
      begin
        if FHovered and Enabled then
          Result := FThemePrimaryHover
        else
          Result := FThemePrimary;
      end;
    lvBadge:
      begin
        if FBadgeColor <> clNone then
          Result := FBadgeColor
        else
          Result := FThemePrimary;
      end;
  else
    Result := FThemeTextPrimary;
  end;
end;

function TFluiLabel.ResolveSurfaceColor(out AHasSurface: Boolean;
  out AAlpha: Byte): TColor;
begin
  AHasSurface := False;
  AAlpha := 255;
  Result := FThemeSurface;

  if FBackgroundColor <> clNone then
  begin
    AHasSurface := True;
    Result := FBackgroundColor;
    Exit;
  end;

  case FVariant of
    lvBadge:
      begin
        AHasSurface := True;
        if FBadgeColor <> clNone then
          Result := FBadgeColor
        else
          Result := FThemePrimary;
        if FThemeIsDark then
          AAlpha := 48
        else
          AAlpha := 28;
      end;
    lvCode:
      begin
        AHasSurface := True;
        Result := FThemeSurfaceMuted;
        AAlpha := 255;
      end;
  else
    if not FTransparent then
    begin
      AHasSurface := True;
      Result := FThemeSurface;
      AAlpha := 255;
    end;
  end;
end;

function TFluiLabel.ResolveBorderColor(out AHasBorder: Boolean;
  out AAlpha: Byte): TColor;
begin
  AHasBorder := False;
  AAlpha := 255;
  Result := FThemeBorder;

  if FBorderColor <> clNone then
  begin
    AHasBorder := True;
    Result := FBorderColor;
    Exit;
  end;

  case FVariant of
    lvBadge:
      begin
        AHasBorder := True;
        if FBadgeColor <> clNone then
          Result := FBadgeColor
        else
          Result := FThemePrimary;
        if FThemeIsDark then
          AAlpha := 120
        else
          AAlpha := 90;
      end;
    lvCode:
      begin
        AHasBorder := True;
        Result := FThemeBorder;
        AAlpha := 255;
      end;
  end;
end;

function TFluiLabel.ResolveEffectiveFontName: string;
begin
  if FVariant = lvCode then
    Result := 'Consolas'
  else
    Result := Font.Name;
end;

function TFluiLabel.ResolveEffectiveFontSize: Single;
begin
  Result := Max(7.0, Single(Abs(Font.Size)));
end;

function TFluiLabel.ResolveEffectiveFontStyle: Integer;
begin
  Result := FontStyleRegular;
  if fsBold in Font.Style then
    Result := Result or FontStyleBold;
  if fsItalic in Font.Style then
    Result := Result or FontStyleItalic;
  if fsStrikeOut in Font.Style then
    Result := Result or FontStyleStrikeout;
  if (fsUnderline in Font.Style) or
     ((FVariant = lvLink) and FHoverUnderline and FHovered and Enabled) then
    Result := Result or FontStyleUnderline;
end;

function TFluiLabel.ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
var
  LRGB: COLORREF;
begin
  LRGB := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LRGB), GetGValue(LRGB), GetBValue(LRGB));
end;

function TFluiLabel.CreateRoundedRectPath(const ARect: TGPRectF;
  ARadius: Single): TGPGraphicsPath;
var
  LR, LDiam, LRight, LBottom: Single;
begin
  Result := TGPGraphicsPath.Create;
  if (ARect.Width <= 0.5) or (ARect.Height <= 0.5) then
    Exit;

  LR := Max(0.0, Min(ARadius, Min(ARect.Width, ARect.Height) * 0.5));
  if LR <= 0.5 then
  begin
    Result.AddRectangle(ARect);
    Exit;
  end;

  LDiam := LR * 2.0;
  LRight := ARect.X + ARect.Width;
  LBottom := ARect.Y + ARect.Height;

  Result.AddArc(ARect.X, ARect.Y, LDiam, LDiam, 180.0, 90.0);
  Result.AddArc(LRight - LDiam, ARect.Y, LDiam, LDiam, 270.0, 90.0);
  Result.AddArc(LRight - LDiam, LBottom - LDiam, LDiam, LDiam, 0.0, 90.0);
  Result.AddArc(ARect.X, LBottom - LDiam, LDiam, LDiam, 90.0, 90.0);
  Result.CloseFigure;
end;

function TFluiLabel.CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
begin
  Result := TGPFontFamily.Create(AFontName);
  if Result.GetLastStatus <> Ok then
  begin
    Result.Free;
    Result := TGPFontFamily.Create('Segoe UI');
    if Result.GetLastStatus <> Ok then
    begin
      Result.Free;
      Result := TGPFontFamily.GenericSansSerif.Clone;
    end;
  end;
end;

procedure TFluiLabel.DrawVectorGlyph(AGraphics: TGPGraphics;
  AGlyph: TFluiLabelGlyph; const ARect: TGPRectF; AColor: TColor; AAlpha: Byte);
var
  LPen: TGPPen;
  LBrush: TGPSolidBrush;
  LCX, LCY, LR: Single;
  LPts: array[0..3] of TGPPointF;
begin
  if (AGraphics = nil) or (AGlyph = lgNone) then
    Exit;

  LCX := ARect.X + ARect.Width * 0.5;
  LCY := ARect.Y + ARect.Height * 0.5;
  LR := Min(ARect.Width, ARect.Height) * 0.44;

  LPen := TGPPen.Create(ColorToGDIP(AColor, AAlpha), 1.5);
  LBrush := TGPSolidBrush.Create(ColorToGDIP(AColor, AAlpha));
  try
    LPen.SetStartCap(LineCapRound);
    LPen.SetEndCap(LineCapRound);
    LPen.SetLineJoin(LineJoinRound);

    case AGlyph of
      lgInfo:
        begin
          AGraphics.DrawEllipse(LPen, LCX - LR, LCY - LR, LR * 2.0, LR * 2.0);
          AGraphics.FillEllipse(LBrush, LCX - 1.0, LCY - LR * 0.52, 2.0, 2.0);
          AGraphics.DrawLine(LPen, LCX, LCY - LR * 0.12, LCX, LCY + LR * 0.52);
        end;
      lgCheck:
        begin
          AGraphics.DrawEllipse(LPen, LCX - LR, LCY - LR, LR * 2.0, LR * 2.0);
          AGraphics.DrawLine(LPen, LCX - LR * 0.45, LCY + LR * 0.04, LCX - LR * 0.10, LCY + LR * 0.40);
          AGraphics.DrawLine(LPen, LCX - LR * 0.10, LCY + LR * 0.40, LCX + LR * 0.48, LCY - LR * 0.34);
        end;
      lgWarning:
        begin
          LPts[0] := MakePoint(LCX, LCY - LR);
          LPts[1] := MakePoint(LCX + LR, LCY + LR * 0.85);
          LPts[2] := MakePoint(LCX - LR, LCY + LR * 0.85);
          LPts[3] := LPts[0];
          AGraphics.DrawLines(LPen, PGPPointF(@LPts[0]), 4);
          AGraphics.DrawLine(LPen, LCX, LCY - LR * 0.32, LCX, LCY + LR * 0.25);
          AGraphics.FillEllipse(LBrush, LCX - 1.0, LCY + LR * 0.46, 2.0, 2.0);
        end;
      lgError:
        begin
          AGraphics.DrawEllipse(LPen, LCX - LR, LCY - LR, LR * 2.0, LR * 2.0);
          AGraphics.DrawLine(LPen, LCX - LR * 0.38, LCY - LR * 0.38, LCX + LR * 0.38, LCY + LR * 0.38);
          AGraphics.DrawLine(LPen, LCX + LR * 0.38, LCY - LR * 0.38, LCX - LR * 0.38, LCY + LR * 0.38);
        end;
      lgSparkles:
        begin
          AGraphics.DrawLine(LPen, LCX, LCY - LR, LCX, LCY + LR);
          AGraphics.DrawLine(LPen, LCX - LR, LCY, LCX + LR, LCY);
          AGraphics.DrawLine(LPen, LCX - LR * 0.55, LCY - LR * 0.55, LCX + LR * 0.55, LCY + LR * 0.55);
          AGraphics.DrawLine(LPen, LCX + LR * 0.55, LCY - LR * 0.55, LCX - LR * 0.55, LCY + LR * 0.55);
        end;
      lgLink:
        begin
          AGraphics.DrawArc(LPen, LCX - LR, LCY - LR * 0.5, LR * 1.1, LR, 90.0, 180.0);
          AGraphics.DrawArc(LPen, LCX - LR * 0.1, LCY - LR * 0.5, LR * 1.1, LR, 270.0, 180.0);
          AGraphics.DrawLine(LPen, LCX - LR * 0.35, LCY, LCX + LR * 0.35, LCY);
        end;
      lgLock:
        begin
          AGraphics.DrawArc(LPen, LCX - LR * 0.52, LCY - LR, LR * 1.04, LR * 1.04, 180.0, 180.0);
          AGraphics.DrawRectangle(LPen, LCX - LR * 0.78, LCY - LR * 0.15, LR * 1.56, LR * 1.08);
        end;
      lgTag:
        begin
          LPts[0] := MakePoint(LCX - LR * 0.85, LCY - LR * 0.85);
          LPts[1] := MakePoint(LCX + LR * 0.05, LCY - LR * 0.85);
          LPts[2] := MakePoint(LCX + LR * 0.88, LCY + LR * 0.05);
          LPts[3] := MakePoint(LCX + LR * 0.05, LCY + LR * 0.88);
          AGraphics.DrawLines(LPen, PGPPointF(@LPts[0]), 4);
          AGraphics.DrawLine(LPen, LPts[3].X, LPts[3].Y, LCX - LR * 0.85, LCY + LR * 0.05);
          AGraphics.DrawLine(LPen, LCX - LR * 0.85, LCY + LR * 0.05, LPts[0].X, LPts[0].Y);
          AGraphics.FillEllipse(LBrush, LCX - LR * 0.50, LCY - LR * 0.50, 2.4, 2.4);
        end;
      lgClock:
        begin
          AGraphics.DrawEllipse(LPen, LCX - LR, LCY - LR, LR * 2.0, LR * 2.0);
          AGraphics.DrawLine(LPen, LCX, LCY, LCX, LCY - LR * 0.55);
          AGraphics.DrawLine(LPen, LCX, LCY, LCX + LR * 0.45, LCY + LR * 0.20);
        end;
    end;
  finally
    LBrush.Free;
    LPen.Free;
  end;
end;

procedure TFluiLabel.UpdateAutoSizeBounds;
var
  LBmp: TBitmap;
  LG: TGPGraphics;
  LFam: TGPFontFamily;
  LFnt: TGPFont;
  LFmt: TGPStringFormat;
  LLayoutRect, LBounds: TGPRectF;
  LText: string;
  LPadX, LPadY: Integer;
  LExtraLeft, LExtraRight: Integer;
  LNewW, LNewH: Integer;
begin
  if (not FAutoSize) or FUpdatingAutoSize or (csLoading in ComponentState) or
     (csDestroying in ComponentState) then
    Exit;

  LText := GetDisplayText;
  if LText = '' then
    LText := ' ';

  LBmp := TBitmap.Create;
  try
    LBmp.SetSize(4, 4);
    LG := TGPGraphics.Create(LBmp.Canvas.Handle);
    try
      LG.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);
      LFam := CreateFontFamilySafe(ResolveEffectiveFontName);
      try
        LFnt := TGPFont.Create(LFam, ResolveEffectiveFontSize, ResolveEffectiveFontStyle, UnitPoint);
        try
          LFmt := TGPStringFormat.Create;
          try
            if not FWordWrap then
              LFmt.SetFormatFlags(StringFormatFlagsNoWrap);

            if UsesPillSurface then
            begin
              LPadX := FPaddingX;
              LPadY := FPaddingY;
            end
            else
            begin
              LPadX := 2;
              LPadY := 2;
            end;

            LExtraLeft := 0;
            if FShowStatusDot then
              Inc(LExtraLeft, 8 + FGlyphSpacing);
            if FPrefixGlyph <> lgNone then
              Inc(LExtraLeft, FGlyphSize + FGlyphSpacing);

            LExtraRight := 0;
            if FRequiredIndicator then
              Inc(LExtraRight, 12);

            if FWordWrap then
              LLayoutRect := MakeRect(0.0, 0.0, Max(32.0, Single(Width - LPadX * 2 - LExtraLeft - LExtraRight)), 4096.0)
            else
              LLayoutRect := MakeRect(0.0, 0.0, 4096.0, 4096.0);

            LG.MeasureString(LText, -1, LFnt, LLayoutRect, LFmt, LBounds);

            LNewW := Max(24, Ceil(LBounds.Width) + LPadX * 2 + LExtraLeft + LExtraRight + 4);
            LNewH := Max(20, Ceil(LBounds.Height) + LPadY * 2 + 2);
            if FPrefixGlyph <> lgNone then
              LNewH := Max(LNewH, FGlyphSize + LPadY * 2 + 2);

            FUpdatingAutoSize := True;
            try
              if FWordWrap then
                Height := LNewH
              else
                SetBounds(Left, Top, LNewW, LNewH);
            finally
              FUpdatingAutoSize := False;
            end;
          finally
            LFmt.Free;
          end;
        finally
          LFnt.Free;
        end;
      finally
        LFam.Free;
      end;
    finally
      LG.Free;
    end;
  finally
    LBmp.Free;
  end;
end;

procedure TFluiLabel.Paint;
var
  LBuf: TBitmap;
  LG: TGPGraphics;
  LSurfaceCol, LFillCol, LBorderCol, LTextCol, LDotCol: TColor;
  LGradStart, LGradEnd: TColor;
  LHasSurface, LHasBorder: Boolean;
  LSurfAlpha, LBorderAlpha, LTextAlpha: Byte;
  LOpacity: Single;
  LOuterBrush: TGPSolidBrush;
  LFillBrush: TGPSolidBrush;
  LBorderPen: TGPPen;
  LBodyRect: TGPRectF;
  LBodyPath: TGPGraphicsPath;
  LRadius: Single;
  LPadX, LPadY: Single;
  LContentRect, LTextRect, LMeasureRect, LTextBounds, LGlyphRect, LReqRect: TGPRectF;
  LText: string;
  LFam: TGPFontFamily;
  LFnt: TGPFont;
  LFmt: TGPStringFormat;
  LTextBrush: TGPSolidBrush;
  LGradBrush: TGPLinearGradientBrush;
  LReqBrush: TGPSolidBrush;
  LDotBrush: TGPSolidBrush;
  LPrefixW, LReqW, LTotalW, LStartX, LCenterY: Single;
  LUsePill: Boolean;
  LAlignH, LAlignV: TStringAlignment;
begin
  if (Width < 2) or (Height < 2) then
    Exit;

  if Enabled then
    LOpacity := 1.0
  else
    LOpacity := 0.48;
  LTextAlpha := ClampByte(Round(255.0 * LOpacity));

  LBuf := TBitmap.Create;
  try
    LBuf.PixelFormat := pf32bit;
    LBuf.SetSize(Width, Height);

    LG := TGPGraphics.Create(LBuf.Canvas.Handle);
    try
      LG.SetSmoothingMode(SmoothingModeAntiAlias);
      LG.SetPixelOffsetMode(PixelOffsetModeHighQuality);
      LG.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);

      // 1. Preencher fundo com a cor exata da superfície do Parent (zero retângulo branco em Dark Mode!)
      LSurfaceCol := GetParentSurfaceColor;
      LOuterBrush := TGPSolidBrush.Create(ColorToGDIP(LSurfaceCol, 255));
      try
        LG.FillRectangle(LOuterBrush, 0.0, 0.0, Single(Width), Single(Height));
      finally
        LOuterBrush.Free;
      end;

      LUsePill := UsesPillSurface;
      LFillCol := ResolveSurfaceColor(LHasSurface, LSurfAlpha);
      LBorderCol := ResolveBorderColor(LHasBorder, LBorderAlpha);
      LTextCol := ResolveTextColor;

      // 2. Superfície arredondada opcional (lvBadge, lvCode ou Transparent = False)
      if LHasSurface or LHasBorder then
      begin
        LBodyRect := MakeRect(0.5, 0.5, Max(1.0, Width - 1.0), Max(1.0, Height - 1.0));
        if FVariant = lvBadge then
          LRadius := Min(LBodyRect.Height * 0.5, Max(Single(FRounding), LBodyRect.Height * 0.5))
        else
          LRadius := Single(FRounding);

        LBodyPath := CreateRoundedRectPath(LBodyRect, LRadius);
        try
          if LHasSurface then
          begin
            LFillBrush := TGPSolidBrush.Create(ColorToGDIP(LFillCol, ClampByte(Round(LSurfAlpha * LOpacity))));
            try
              LG.FillPath(LFillBrush, LBodyPath);
            finally
              LFillBrush.Free;
            end;
          end;

          if LHasBorder and (FBorderWidth > 0.05) then
          begin
            LBorderPen := TGPPen.Create(ColorToGDIP(LBorderCol, ClampByte(Round(LBorderAlpha * LOpacity))), FBorderWidth);
            try
              LG.DrawPath(LBorderPen, LBodyPath);
            finally
              LBorderPen.Free;
            end;
          end;
        finally
          LBodyPath.Free;
        end;
      end;

      // 3. Layout de texto + status dot + glyph + asterisco obrigatório
      if LUsePill then
      begin
        LPadX := FPaddingX;
        LPadY := FPaddingY;
      end
      else
      begin
        LPadX := 1.0;
        LPadY := 1.0;
      end;

      LContentRect := MakeRect(
        LPadX,
        LPadY,
        Max(2.0, Width - LPadX * 2.0),
        Max(2.0, Height - LPadY * 2.0)
      );

      LText := GetDisplayText;
      LFam := CreateFontFamilySafe(ResolveEffectiveFontName);
      try
        LFnt := TGPFont.Create(LFam, ResolveEffectiveFontSize, ResolveEffectiveFontStyle, UnitPoint);
        try
          LFmt := TGPStringFormat.Create;
          try
            if not FWordWrap then
              LFmt.SetFormatFlags(StringFormatFlagsNoWrap);
            if FEllipsis and (not FWordWrap) then
              LFmt.SetTrimming(StringTrimmingEllipsisCharacter);

            case FAlignment of
              taCenter:       LAlignH := StringAlignmentCenter;
              taRightJustify: LAlignH := StringAlignmentFar;
            else
              LAlignH := StringAlignmentNear;
            end;

            case FVerticalAlignment of
              taAlignTop:    LAlignV := StringAlignmentNear;
              taAlignBottom: LAlignV := StringAlignmentFar;
            else
              LAlignV := StringAlignmentCenter;
            end;

            LPrefixW := 0.0;
            if FShowStatusDot then
              LPrefixW := LPrefixW + 8.0 + FGlyphSpacing;
            if FPrefixGlyph <> lgNone then
              LPrefixW := LPrefixW + FGlyphSize + FGlyphSpacing;

            LReqW := 0.0;
            if FRequiredIndicator then
              LReqW := 11.0;

            LMeasureRect := MakeRect(0.0, 0.0, Max(8.0, LContentRect.Width - LPrefixW - LReqW), LContentRect.Height);
            LG.MeasureString(LText, -1, LFnt, LMeasureRect, LFmt, LTextBounds);

            LCenterY := LContentRect.Y + LContentRect.Height * 0.5;
            if FVerticalAlignment = taAlignTop then
              LCenterY := LContentRect.Y + Min(LContentRect.Height * 0.5, Max(Single(FGlyphSize) * 0.5, LTextBounds.Height * 0.5))
            else if FVerticalAlignment = taAlignBottom then
              LCenterY := LContentRect.Y + LContentRect.Height - Min(LContentRect.Height * 0.5, Max(Single(FGlyphSize) * 0.5, LTextBounds.Height * 0.5));

            if (not FWordWrap) and ((LPrefixW > 0.0) or (LReqW > 0.0)) then
            begin
              LTotalW := Min(LContentRect.Width, LPrefixW + LTextBounds.Width + LReqW);
              case FAlignment of
                taCenter:       LStartX := LContentRect.X + Max(0.0, (LContentRect.Width - LTotalW) * 0.5);
                taRightJustify: LStartX := LContentRect.X + Max(0.0, LContentRect.Width - LTotalW);
              else
                LStartX := LContentRect.X;
              end;

              if FShowStatusDot then
              begin
                if FStatusDotColor <> clNone then
                  LDotCol := FStatusDotColor
                else
                  LDotCol := LTextCol;
                LDotBrush := TGPSolidBrush.Create(ColorToGDIP(LDotCol, LTextAlpha));
                try
                  LG.FillEllipse(LDotBrush, LStartX, LCenterY - 3.5, 7.0, 7.0);
                finally
                  LDotBrush.Free;
                end;
                LStartX := LStartX + 7.0 + FGlyphSpacing;
              end;

              if FPrefixGlyph <> lgNone then
              begin
                LGlyphRect := MakeRect(LStartX, LCenterY - FGlyphSize * 0.5, FGlyphSize, FGlyphSize);
                DrawVectorGlyph(LG, FPrefixGlyph, LGlyphRect, LTextCol, LTextAlpha);
                LStartX := LStartX + FGlyphSize + FGlyphSpacing;
              end;

              LTextRect := MakeRect(
                LStartX,
                LContentRect.Y,
                Max(2.0, (LContentRect.X + LContentRect.Width) - LStartX - LReqW),
                LContentRect.Height
              );
              LFmt.SetAlignment(StringAlignmentNear);
              LFmt.SetLineAlignment(LAlignV);
            end
            else
            begin
              LStartX := LContentRect.X;
              if FShowStatusDot then
              begin
                if FStatusDotColor <> clNone then
                  LDotCol := FStatusDotColor
                else
                  LDotCol := LTextCol;
                LDotBrush := TGPSolidBrush.Create(ColorToGDIP(LDotCol, LTextAlpha));
                try
                  LG.FillEllipse(LDotBrush, LStartX, LCenterY - 3.5, 7.0, 7.0);
                finally
                  LDotBrush.Free;
                end;
                LStartX := LStartX + 7.0 + FGlyphSpacing;
              end;

              if FPrefixGlyph <> lgNone then
              begin
                LGlyphRect := MakeRect(LStartX, LCenterY - FGlyphSize * 0.5, FGlyphSize, FGlyphSize);
                DrawVectorGlyph(LG, FPrefixGlyph, LGlyphRect, LTextCol, LTextAlpha);
                LStartX := LStartX + FGlyphSize + FGlyphSpacing;
              end;

              LTextRect := MakeRect(
                LStartX,
                LContentRect.Y,
                Max(2.0, (LContentRect.X + LContentRect.Width) - LStartX - LReqW),
                LContentRect.Height
              );
              LFmt.SetAlignment(LAlignH);
              LFmt.SetLineAlignment(LAlignV);
            end;

            // 4. Desenhar o texto (Gradiente ou Sólido)
            if (FVariant = lvGradient) and (not FCopiedFeedback) and (FTextColor = clNone) then
            begin
              if FGradientColorStart <> clNone then
                LGradStart := FGradientColorStart
              else
                LGradStart := FThemePrimary;

              if FGradientColorEnd <> clNone then
                LGradEnd := FGradientColorEnd
              else
                LGradEnd := FThemeFocusRing;

              LGradBrush := TGPLinearGradientBrush.Create(
                MakePoint(LTextRect.X, LTextRect.Y),
                MakePoint(LTextRect.X + Max(24.0, Min(LTextRect.Width, LTextBounds.Width + 8.0)), LTextRect.Y),
                ColorToGDIP(LGradStart, LTextAlpha),
                ColorToGDIP(LGradEnd, LTextAlpha)
              );
              try
                LG.DrawString(LText, -1, LFnt, LTextRect, LFmt, LGradBrush);
              finally
                LGradBrush.Free;
              end;
            end
            else
            begin
              LTextBrush := TGPSolidBrush.Create(ColorToGDIP(LTextCol, LTextAlpha));
              try
                LG.DrawString(LText, -1, LFnt, LTextRect, LFmt, LTextBrush);
              finally
                LTextBrush.Free;
              end;
            end;

            // 5. Asterisco obrigatório (*) vermelho semântico do tema
            if FRequiredIndicator then
            begin
              LReqRect := MakeRect(
                Min(LContentRect.X + LContentRect.Width - 10.0, LTextRect.X + LTextBounds.Width + 1.0),
                LContentRect.Y,
                10.0,
                LContentRect.Height
              );
              LReqBrush := TGPSolidBrush.Create(ColorToGDIP(FThemeDanger, LTextAlpha));
              try
                LFmt.SetAlignment(StringAlignmentNear);
                LG.DrawString('*', -1, LFnt, LReqRect, LFmt, LReqBrush);
              finally
                LReqBrush.Free;
              end;
            end;
          finally
            LFmt.Free;
          end;
        finally
          LFnt.Free;
        end;
      finally
        LFam.Free;
      end;
    finally
      LG.Free;
    end;

    Canvas.Draw(0, 0, LBuf);
  finally
    LBuf.Free;
  end;
end;

procedure TFluiLabel.Click;
begin
  if not Enabled then
    Exit;

  if FCopyOnClick then
    CopyTextToClipboard;

  if (FURL <> '') and FAutoOpenURL and (not (csDesigning in ComponentState)) then
    ShellExecute(0, 'open', PChar(FURL), nil, nil, SW_SHOWNORMAL);

  inherited Click;
end;

procedure TFluiLabel.Resize;
begin
  inherited Resize;
  if FAutoSize and FWordWrap then
    UpdateAutoSizeBounds;
  Invalidate;
end;

procedure TFluiLabel.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if Enabled and IsInteractive and ((Key = VK_RETURN) or (Key = VK_SPACE)) then
  begin
    Key := 0;
    Click;
  end;
end;

procedure TFluiLabel.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiLabel.CMMouseEnter(var Message: TMessage);
begin
  inherited;
  FHovered := True;
  if IsInteractive then
    Invalidate;
end;

procedure TFluiLabel.CMMouseLeave(var Message: TMessage);
begin
  inherited;
  FHovered := False;
  if IsInteractive then
    Invalidate;
end;

procedure TFluiLabel.CMTextChanged(var Message: TMessage);
begin
  inherited;
  UpdateAutoSizeBounds;
  Invalidate;
end;

procedure TFluiLabel.CMFontChanged(var Message: TMessage);
begin
  inherited;
  UpdateAutoSizeBounds;
  Invalidate;
end;

procedure TFluiLabel.WMFluiThemeChanged(var Message: TMessage);
begin
  Invalidate;
  Message.Result := 1;
end;

procedure TFluiLabel.SetVariant(const Value: TFluiLabelVariant);
begin
  if FVariant <> Value then
  begin
    FVariant := Value;
    ApplyVariantTypography;
    UpdateCursorStyle;
    TabStop := (FVariant = lvLink);
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetAutoTheme(const Value: Boolean);
begin
  if FAutoTheme <> Value then
  begin
    FAutoTheme := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetTransparent(const Value: Boolean);
begin
  if FTransparent <> Value then
  begin
    FTransparent := Value;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetAutoSizeProp(const Value: Boolean);
begin
  if FAutoSize <> Value then
  begin
    FAutoSize := Value;
    if FAutoSize then
      UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetAlignment(const Value: TAlignment);
begin
  if FAlignment <> Value then
  begin
    FAlignment := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetVerticalAlignment(const Value: TVerticalAlignment);
begin
  if FVerticalAlignment <> Value then
  begin
    FVerticalAlignment := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetWordWrap(const Value: Boolean);
begin
  if FWordWrap <> Value then
  begin
    FWordWrap := Value;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetEllipsis(const Value: Boolean);
begin
  if FEllipsis <> Value then
  begin
    FEllipsis := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetTextTransform(const Value: TFluiLabelTransform);
begin
  if FTextTransform <> Value then
  begin
    FTextTransform := Value;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetTextColor(const Value: TColor);
begin
  if FTextColor <> Value then
  begin
    FTextColor := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetBackgroundColor(const Value: TColor);
begin
  if FBackgroundColor <> Value then
  begin
    FBackgroundColor := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetBadgeColor(const Value: TColor);
begin
  if FBadgeColor <> Value then
  begin
    FBadgeColor := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetGradientColorStart(const Value: TColor);
begin
  if FGradientColorStart <> Value then
  begin
    FGradientColorStart := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetGradientColorEnd(const Value: TColor);
begin
  if FGradientColorEnd <> Value then
  begin
    FGradientColorEnd := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetStatusDotColor(const Value: TColor);
begin
  if FStatusDotColor <> Value then
  begin
    FStatusDotColor := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetRounding(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(0, Min(32, Value));
  if FRounding <> LClamped then
  begin
    FRounding := LClamped;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetBorderWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := EnsureRange(Value, 0.0, 4.0);
  if Abs(FBorderWidth - LClamped) > 0.01 then
  begin
    FBorderWidth := LClamped;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetPaddingX(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(0, Min(32, Value));
  if FPaddingX <> LClamped then
  begin
    FPaddingX := LClamped;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetPaddingY(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(0, Min(24, Value));
  if FPaddingY <> LClamped then
  begin
    FPaddingY := LClamped;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetRequiredIndicator(const Value: Boolean);
begin
  if FRequiredIndicator <> Value then
  begin
    FRequiredIndicator := Value;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetShowStatusDot(const Value: Boolean);
begin
  if FShowStatusDot <> Value then
  begin
    FShowStatusDot := Value;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetPrefixGlyph(const Value: TFluiLabelGlyph);
begin
  if FPrefixGlyph <> Value then
  begin
    FPrefixGlyph := Value;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetGlyphSize(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(10, Min(32, Value));
  if FGlyphSize <> LClamped then
  begin
    FGlyphSize := LClamped;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetGlyphSpacing(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := Max(0, Min(24, Value));
  if FGlyphSpacing <> LClamped then
  begin
    FGlyphSpacing := LClamped;
    UpdateAutoSizeBounds;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetURL(const Value: string);
begin
  if FURL <> Value then
  begin
    FURL := Value;
    UpdateCursorStyle;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetHoverUnderline(const Value: Boolean);
begin
  if FHoverUnderline <> Value then
  begin
    FHoverUnderline := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetCopyOnClick(const Value: Boolean);
begin
  if FCopyOnClick <> Value then
  begin
    FCopyOnClick := Value;
    UpdateCursorStyle;
  end;
end;

procedure TFluiLabel.SetThemeIsDark(const Value: Boolean);
begin
  if FThemeIsDark <> Value then
  begin
    FThemeIsDark := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeTextPrimary(const Value: TColor);
begin
  if FThemeTextPrimary <> Value then
  begin
    FThemeTextPrimary := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeTextSecondary(const Value: TColor);
begin
  if FThemeTextSecondary <> Value then
  begin
    FThemeTextSecondary := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeTextMuted(const Value: TColor);
begin
  if FThemeTextMuted <> Value then
  begin
    FThemeTextMuted := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemePrimary(const Value: TColor);
begin
  if FThemePrimary <> Value then
  begin
    FThemePrimary := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemePrimaryHover(const Value: TColor);
begin
  if FThemePrimaryHover <> Value then
  begin
    FThemePrimaryHover := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeSurface(const Value: TColor);
begin
  if FThemeSurface <> Value then
  begin
    FThemeSurface := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeSurfaceMuted(const Value: TColor);
begin
  if FThemeSurfaceMuted <> Value then
  begin
    FThemeSurfaceMuted := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeBorder(const Value: TColor);
begin
  if FThemeBorder <> Value then
  begin
    FThemeBorder := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeSuccess(const Value: TColor);
begin
  if FThemeSuccess <> Value then
  begin
    FThemeSuccess := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeWarning(const Value: TColor);
begin
  if FThemeWarning <> Value then
  begin
    FThemeWarning := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeDanger(const Value: TColor);
begin
  if FThemeDanger <> Value then
  begin
    FThemeDanger := Value;
    Invalidate;
  end;
end;

procedure TFluiLabel.SetThemeFocusRing(const Value: TColor);
begin
  if FThemeFocusRing <> Value then
  begin
    FThemeFocusRing := Value;
    Invalidate;
  end;
end;

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiLabel]);
end;

end.
