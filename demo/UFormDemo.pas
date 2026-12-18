unit UFormDemo;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage,
  FluiLabel4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    ScrollBox1: TScrollBox;
    gbTheme: TGroupBox;
    lbThemeHint: TLabel;
    btnThemeLight: TButton;
    btnThemeDark: TButton;
    btnThemeIndigo: TButton;
    btnThemeEmerald: TButton;
    chkAutoTheme: TCheckBox;
    gbTypography: TGroupBox;
    lbVariant: TLabel;
    lbTransform: TLabel;
    lbCaption: TLabel;
    lbAlign: TLabel;
    lbGlyph: TLabel;
    lbRounding: TLabel;
    cbbVariant: TComboBox;
    cbbTransform: TComboBox;
    edtCaption: TEdit;
    cbbAlign: TComboBox;
    cbbGlyph: TComboBox;
    tbarRounding: TTrackBar;
    gbFlags: TGroupBox;
    chkStatusDot: TCheckBox;
    chkRequired: TCheckBox;
    chkTransparent: TCheckBox;
    chkCopyOnClick: TCheckBox;
    chkWordWrap: TCheckBox;
    chkEnabled: TCheckBox;
    chkHoverUnderline: TCheckBox;
    gbColors: TGroupBox;
    lbTextColor: TLabel;
    lbBadgeColor: TLabel;
    cbTextColor: TColorBox;
    cbBadgeColor: TColorBox;
    btnResetColors: TButton;
    pnlPreviewContainer: TPanel;
    pnlHeroCard: TPanel;
    lblHeroSection: TFluiLabel;
    lblThemeBadge: TFluiLabel;
    pnlHeroStage: TPanel;
    lblHero: TFluiLabel;
    lblEventStatus: TFluiLabel;
    pnlTypographyCard: TPanel;
    lblTypoTitle: TFluiLabel;
    lblExCaption: TFluiLabel;
    lblExHeading: TFluiLabel;
    lblExSubheading: TFluiLabel;
    lblExSubtitle: TFluiLabel;
    lblExBody: TFluiLabel;
    lblExMuted: TFluiLabel;
    lblExGradient: TFluiLabel;
    pnlSemanticCard: TPanel;
    lblSemTitle: TFluiLabel;
    lblSemPrimary: TFluiLabel;
    lblSemSuccess: TFluiLabel;
    lblSemWarning: TFluiLabel;
    lblSemDanger: TFluiLabel;
    lblBadgeOnline: TFluiLabel;
    lblBadgeWarn: TFluiLabel;
    lblBadgeErr: TFluiLabel;
    lblBadgeNew: TFluiLabel;
    lblRequiredField: TFluiLabel;
    lblLinkDocs: TFluiLabel;
    lblCodeTitle: TFluiLabel;
    lblCodeInstall: TFluiLabel;
    lblFooterNote: TFluiLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnThemeLightClick(Sender: TObject);
    procedure btnThemeDarkClick(Sender: TObject);
    procedure btnThemeIndigoClick(Sender: TObject);
    procedure btnThemeEmeraldClick(Sender: TObject);
    procedure LiveConfigChange(Sender: TObject);
    procedure ColorOverrideChange(Sender: TObject);
    procedure btnResetColorsClick(Sender: TObject);
    procedure InteractiveLabelClick(Sender: TObject);
    procedure LabelCopied(Sender: TObject);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure SyncControlsFromHero;
    procedure ApplyPreviewTheme(ADark: Boolean; APrimary, APrimaryHover, AFocusRing: TColor;
      const AThemeName: string);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;

procedure TFormDemo.RegisterGoogleSansFont;
var
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I, J: Integer;
begin
  FLoadedFontPath := '';
  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[1] := LBaseDir + '..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[2] := LBaseDir + '..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[3] := LBaseDir + '..\..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      if AddFontResourceEx(PChar(LCandidates[I]), FLUI_FR_PRIVATE, nil) > 0 then
      begin
        FLoadedFontPath := LCandidates[I];
        Font.Name := 'Google Sans';
        lbTitleSettings.Font.Name := 'Google Sans';
        for J := 0 to ComponentCount - 1 do
          if (Components[J] is TFluiLabel) and (TFluiLabel(Components[J]).Variant <> lvCode) then
            TFluiLabel(Components[J]).Font.Name := 'Google Sans';
      end;
      Break;
    end;
  end;
end;

procedure TFormDemo.UnregisterGoogleSansFont;
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FLUI_FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  LStream: TResourceStream;
  LPng: TPngImage;
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      LPng := TPngImage.Create;
      try
        LPng.LoadFromStream(LStream);
        imgFlui.Picture.Assign(LPng);
        Exit;
      finally
        LPng.Free;
      end;
    finally
      LStream.Free;
    end;
  end;

  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'assets\FLUI-logo.png';
  LCandidates[1] := LBaseDir + '..\assets\FLUI-logo.png';
  LCandidates[2] := LBaseDir + '..\..\assets\FLUI-logo.png';
  LCandidates[3] := LBaseDir + '..\..\..\assets\FLUI-logo.png';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidates[I]);
      Exit;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterGoogleSansFont;
  LoadFluiLogo;
  SyncControlsFromHero;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.SyncControlsFromHero;
begin
  FUpdatingUI := True;
  try
    cbbVariant.ItemIndex := Ord(lblHero.Variant);
    cbbTransform.ItemIndex := Ord(lblHero.TextTransform);
    edtCaption.Text := lblHero.Caption;
    cbbAlign.ItemIndex := Ord(lblHero.Alignment);
    cbbGlyph.ItemIndex := Ord(lblHero.PrefixGlyph);
    tbarRounding.Position := lblHero.Rounding;
    chkAutoTheme.Checked := lblHero.AutoTheme;
    chkStatusDot.Checked := lblHero.ShowStatusDot;
    chkRequired.Checked := lblHero.RequiredIndicator;
    chkTransparent.Checked := lblHero.Transparent;
    chkCopyOnClick.Checked := lblHero.CopyOnClick;
    chkWordWrap.Checked := lblHero.WordWrap;
    chkEnabled.Checked := lblHero.Enabled;
    chkHoverUnderline.Checked := lblHero.HoverUnderline;
    cbTextColor.Selected := lblHero.TextColor;
    cbBadgeColor.Selected := lblHero.BadgeColor;
    lbRounding.Caption := Format('Arredondamento: %d px', [lblHero.Rounding]);
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.ApplyPreviewTheme(ADark: Boolean; APrimary, APrimaryHover,
  AFocusRing: TColor; const AThemeName: string);
var
  I: Integer;
  LLbl: TFluiLabel;
begin
  if ADark then
  begin
    pnlPreviewContainer.Color := FLUI_LABEL_ZINC_950;
    pnlHeroCard.Color := FLUI_LABEL_ZINC_900;
    pnlHeroStage.Color := FLUI_LABEL_ZINC_800;
    pnlTypographyCard.Color := FLUI_LABEL_ZINC_900;
    pnlSemanticCard.Color := FLUI_LABEL_ZINC_900;
  end
  else
  begin
    pnlPreviewContainer.Color := $00F8F8F8;
    pnlHeroCard.Color := clWhite;
    pnlHeroStage.Color := FLUI_LABEL_ZINC_50;
    pnlTypographyCard.Color := clWhite;
    pnlSemanticCard.Color := clWhite;
  end;

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TFluiLabel then
    begin
      LLbl := TFluiLabel(Components[I]);
      if LLbl.AutoTheme then
      begin
        LLbl.ApplyThemePreset(ADark);
        LLbl.ThemePrimary := APrimary;
        LLbl.ThemePrimaryHover := APrimaryHover;
        LLbl.ThemeFocusRing := AFocusRing;
        if LLbl.HandleAllocated then
          SendMessage(LLbl.Handle, WM_FLUI_THEME_CHANGED, 0, 0);
      end;
    end;
  end;

  lblThemeBadge.Caption := 'Tema: ' + AThemeName;
  lblEventStatus.Caption := 'Tema aplicado ao vivo (' + AThemeName + ') via tokens + WM_FLUI_THEME_CHANGED.';
end;

procedure TFormDemo.btnThemeLightClick(Sender: TObject);
begin
  ApplyPreviewTheme(False, FLUI_LABEL_BLUE_600, FLUI_LABEL_BLUE_700, FLUI_LABEL_VIOLET_600, 'Claro');
end;

procedure TFormDemo.btnThemeDarkClick(Sender: TObject);
begin
  ApplyPreviewTheme(True, FLUI_LABEL_BLUE_400, FLUI_LABEL_BLUE_600, $00FA8BA7, 'Escuro');
end;

procedure TFormDemo.btnThemeIndigoClick(Sender: TObject);
begin
  ApplyPreviewTheme(True, $00F16663, $00E5464F, $00D4B606, 'Índigo Dark');
end;

procedure TFormDemo.btnThemeEmeraldClick(Sender: TObject);
begin
  ApplyPreviewTheme(False, FLUI_LABEL_SUCCESS, $00577804, $00D4B606, 'Esmeralda');
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;

  lblHero.AutoTheme := chkAutoTheme.Checked;
  if cbbVariant.ItemIndex >= 0 then
    lblHero.Variant := TFluiLabelVariant(cbbVariant.ItemIndex);
  if cbbTransform.ItemIndex >= 0 then
    lblHero.TextTransform := TFluiLabelTransform(cbbTransform.ItemIndex);
  lblHero.Caption := edtCaption.Text;
  if cbbAlign.ItemIndex >= 0 then
    lblHero.Alignment := TAlignment(cbbAlign.ItemIndex);
  if cbbGlyph.ItemIndex >= 0 then
    lblHero.PrefixGlyph := TFluiLabelGlyph(cbbGlyph.ItemIndex);
  lblHero.Rounding := tbarRounding.Position;
  lblHero.ShowStatusDot := chkStatusDot.Checked;
  lblHero.RequiredIndicator := chkRequired.Checked;
  lblHero.Transparent := chkTransparent.Checked;
  lblHero.CopyOnClick := chkCopyOnClick.Checked;
  lblHero.WordWrap := chkWordWrap.Checked;
  lblHero.Enabled := chkEnabled.Checked;
  lblHero.HoverUnderline := chkHoverUnderline.Checked;

  lbRounding.Caption := Format('Arredondamento: %d px', [lblHero.Rounding]);
end;

procedure TFormDemo.ColorOverrideChange(Sender: TObject);
begin
  if FUpdatingUI then
    Exit;

  lblHero.TextColor := cbTextColor.Selected;
  lblHero.BadgeColor := cbBadgeColor.Selected;
end;

procedure TFormDemo.btnResetColorsClick(Sender: TObject);
begin
  lblHero.ResetCustomColors;
  SyncControlsFromHero;
  lblEventStatus.Caption := 'Cores personalizadas resetadas — seguindo o tema ativo novamente.';
end;

procedure TFormDemo.InteractiveLabelClick(Sender: TObject);
begin
  if Sender is TFluiLabel then
    lblEventStatus.Caption := 'Clique em ' + TFluiLabel(Sender).Name + ' (' + TFluiLabel(Sender).Caption + ')';
end;

procedure TFormDemo.LabelCopied(Sender: TObject);
begin
  if Sender is TFluiLabel then
    lblEventStatus.Caption := 'Texto copiado para a área de transferência: ' + TFluiLabel(Sender).Caption;
end;

end.
