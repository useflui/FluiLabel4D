object FormDemo: TFormDemo
  Left = 0
  Top = 0
  Caption = 'FluiLabel4D - Demonstra'#231#227'o Interativa (Compat'#237'vel com FluiTheme4D)'
  ClientHeight = 790
  ClientWidth = 1040
  Color = clWhite
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 15
  object imgFlui: TImage
    Left = 24
    Top = 18
    Width = 148
    Height = 62
    Center = True
    Proportional = True
  end
  object lbTitleSettings: TLabel
    Left = 184
    Top = 36
    Width = 216
    Height = 25
    Caption = 'Configura'#231#245'es | Props'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 1775640
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 88
    Width = 424
    Height = 702
    HorzScrollBar.Visible = False
    Anchors = [akLeft, akTop, akBottom]
    BorderStyle = bsNone
    Color = clWhite
    DoubleBuffered = True
    ParentColor = False
    ParentDoubleBuffered = False
    TabOrder = 0
    object gbTheme: TGroupBox
      Left = 14
      Top = 8
      Width = 396
      Height = 114
      Caption = ' Tema ao Vivo (Compat'#237'vel com FluiTheme4D) '
      TabOrder = 0
      object lbThemeHint: TLabel
        Left = 14
        Top = 22
        Width = 368
        Height = 15
        Caption = 'Troque o tema e veja todos os TFluiLabel reagirem juntos:'
      end
      object btnThemeLight: TButton
        Left = 14
        Top = 44
        Width = 86
        Height = 28
        Caption = 'Claro'
        TabOrder = 0
        OnClick = btnThemeLightClick
      end
      object btnThemeDark: TButton
        Left = 108
        Top = 44
        Width = 86
        Height = 28
        Caption = 'Escuro'
        TabOrder = 1
        OnClick = btnThemeDarkClick
      end
      object btnThemeIndigo: TButton
        Left = 202
        Top = 44
        Width = 86
        Height = 28
        Caption = #205'ndigo'
        TabOrder = 2
        OnClick = btnThemeIndigoClick
      end
      object btnThemeEmerald: TButton
        Left = 296
        Top = 44
        Width = 86
        Height = 28
        Caption = 'Esmeralda'
        TabOrder = 3
        OnClick = btnThemeEmeraldClick
      end
      object chkAutoTheme: TCheckBox
        Left = 14
        Top = 82
        Width = 368
        Height = 17
        Caption = 'AutoTheme ativo no Hero (reage automaticamente ao tema)'
        Checked = True
        State = cbChecked
        TabOrder = 4
        OnClick = LiveConfigChange
      end
    end
    object gbTypography: TGroupBox
      Left = 14
      Top = 132
      Width = 396
      Height = 244
      Caption = ' Variante, Texto e Alinhamento '
      TabOrder = 1
      object lbVariant: TLabel
        Left = 14
        Top = 24
        Width = 96
        Height = 15
        Caption = 'Variante (Variant):'
      end
      object lbTransform: TLabel
        Left = 208
        Top = 24
        Width = 108
        Height = 15
        Caption = 'Transforma'#231#227'o:'
      end
      object lbCaption: TLabel
        Left = 14
        Top = 78
        Width = 88
        Height = 15
        Caption = 'Texto (Caption):'
      end
      object lbAlign: TLabel
        Left = 14
        Top = 132
        Width = 114
        Height = 15
        Caption = 'Alinhamento Horiz.:'
      end
      object lbGlyph: TLabel
        Left = 208
        Top = 132
        Width = 128
        Height = 15
        Caption = #205'cone (PrefixGlyph):'
      end
      object lbRounding: TLabel
        Left = 14
        Top = 186
        Width = 140
        Height = 15
        Caption = 'Arredondamento: 8 px'
      end
      object cbbVariant: TComboBox
        Left = 14
        Top = 42
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 0
        OnChange = LiveConfigChange
        Items.Strings = (
          'lvBody'
          'lvHeading'
          'lvSubheading'
          'lvSubtitle'
          'lvMuted'
          'lvCaption'
          'lvPrimary'
          'lvSuccess'
          'lvWarning'
          'lvDanger'
          'lvLink'
          'lvBadge'
          'lvCode'
          'lvGradient')
      end
      object cbbTransform: TComboBox
        Left = 208
        Top = 42
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 1
        OnChange = LiveConfigChange
        Items.Strings = (
          'ltNone'
          'ltUpperCase'
          'ltLowerCase'
          'ltTitleCase')
      end
      object edtCaption: TEdit
        Left = 14
        Top = 96
        Width = 368
        Height = 23
        TabOrder = 2
        Text = 'FluiLabel4D '#8226' Tipografia Adaptativa'
        OnChange = LiveConfigChange
      end
      object cbbAlign: TComboBox
        Left = 14
        Top = 150
        Width = 178
        Height = 23
        Style = csDropDownList
        TabOrder = 3
        OnChange = LiveConfigChange
        Items.Strings = (
          'taLeftJustify'
          'taRightJustify'
          'taCenter')
      end
      object cbbGlyph: TComboBox
        Left = 208
        Top = 150
        Width = 174
        Height = 23
        Style = csDropDownList
        TabOrder = 4
        OnChange = LiveConfigChange
        Items.Strings = (
          'lgNone'
          'lgInfo'
          'lgCheck'
          'lgWarning'
          'lgError'
          'lgSparkles'
          'lgLink'
          'lgLock'
          'lgTag'
          'lgClock')
      end
      object tbarRounding: TTrackBar
        Left = 10
        Top = 204
        Width = 376
        Height = 28
        Frequency = 4
        Max = 24
        Position = 8
        TabOrder = 5
        OnChange = LiveConfigChange
      end
    end
    object gbFlags: TGroupBox
      Left = 14
      Top = 386
      Width = 396
      Height = 140
      Caption = ' Recursos e Estados '
      TabOrder = 2
      object chkStatusDot: TCheckBox
        Left = 14
        Top = 26
        Width = 178
        Height = 17
        Caption = 'Ponto de Status (StatusDot)'
        TabOrder = 0
        OnClick = LiveConfigChange
      end
      object chkRequired: TCheckBox
        Left = 204
        Top = 26
        Width = 178
        Height = 17
        Caption = 'Obrigat'#243'rio (Asterisco *)'
        TabOrder = 1
        OnClick = LiveConfigChange
      end
      object chkTransparent: TCheckBox
        Left = 14
        Top = 54
        Width = 178
        Height = 17
        Caption = 'Transparente (Transparent)'
        Checked = True
        State = cbChecked
        TabOrder = 2
        OnClick = LiveConfigChange
      end
      object chkCopyOnClick: TCheckBox
        Left = 204
        Top = 54
        Width = 178
        Height = 17
        Caption = 'Copiar ao Clicar'
        TabOrder = 3
        OnClick = LiveConfigChange
      end
      object chkWordWrap: TCheckBox
        Left = 14
        Top = 82
        Width = 178
        Height = 17
        Caption = 'Quebra de Linha (WordWrap)'
        TabOrder = 4
        OnClick = LiveConfigChange
      end
      object chkEnabled: TCheckBox
        Left = 204
        Top = 82
        Width = 178
        Height = 17
        Caption = 'Habilitado (Enabled)'
        Checked = True
        State = cbChecked
        TabOrder = 5
        OnClick = LiveConfigChange
      end
      object chkHoverUnderline: TCheckBox
        Left = 14
        Top = 110
        Width = 368
        Height = 17
        Caption = 'Sublinhado no Hover (lvLink / HoverUnderline)'
        Checked = True
        State = cbChecked
        TabOrder = 6
        OnClick = LiveConfigChange
      end
    end
    object gbColors: TGroupBox
      Left = 14
      Top = 536
      Width = 396
      Height = 136
      Caption = ' Sobrescrita Manual de Cores (Opcional) '
      TabOrder = 3
      object lbTextColor: TLabel
        Left = 14
        Top = 24
        Width = 114
        Height = 15
        Caption = 'TextColor (override):'
      end
      object lbBadgeColor: TLabel
        Left = 208
        Top = 24
        Width = 122
        Height = 15
        Caption = 'BadgeColor (override):'
      end
      object cbTextColor: TColorBox
        Left = 14
        Top = 42
        Width = 178
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        Selected = clNone
        TabOrder = 0
        OnChange = ColorOverrideChange
      end
      object cbBadgeColor: TColorBox
        Left = 208
        Top = 42
        Width = 174
        Height = 22
        Style = [cbStandardColors, cbExtendedColors, cbIncludeNone, cbCustomColor]
        Selected = clNone
        TabOrder = 1
        OnChange = ColorOverrideChange
      end
      object btnResetColors: TButton
        Left = 14
        Top = 82
        Width = 368
        Height = 32
        Caption = 'Restaurar Cores do Tema (ResetCustomColors)'
        TabOrder = 2
        OnClick = btnResetColorsClick
      end
    end
  end
  object pnlPreviewContainer: TPanel
    Left = 424
    Top = 0
    Width = 616
    Height = 790
    Align = alRight
    BevelOuter = bvNone
    Color = 16316664
    DoubleBuffered = True
    ParentBackground = False
    ParentDoubleBuffered = False
    TabOrder = 1
    object pnlHeroCard: TPanel
      Left = 16
      Top = 14
      Width = 584
      Height = 168
      BevelOuter = bvNone
      BorderStyle = bsSingle
      Color = clWhite
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 0
      object lblHeroSection: TFluiLabel
        Left = 18
        Top = 12
        Width = 360
        Height = 24
        Variant = lvSubheading
        Caption = 'Pr'#233'-visualiza'#231#227'o ao Vivo (TFluiLabel)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object lblThemeBadge: TFluiLabel
        Left = 422
        Top = 12
        Width = 142
        Height = 24
        Variant = lvBadge
        Alignment = taCenter
        ShowStatusDot = True
        Caption = 'Tema: Claro'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object pnlHeroStage: TPanel
        Left = 18
        Top = 44
        Width = 546
        Height = 82
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = 16448250
        DoubleBuffered = True
        ParentBackground = False
        ParentDoubleBuffered = False
        TabOrder = 2
        object lblHero: TFluiLabel
          Left = 16
          Top = 18
          Width = 512
          Height = 44
          Variant = lvGradient
          Alignment = taCenter
          PrefixGlyph = lgSparkles
          GlyphSize = 18
          Caption = 'FluiLabel4D '#8226' Tipografia Adaptativa'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 1775640
          Font.Height = -21
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          OnClick = InteractiveLabelClick
          OnCopied = LabelCopied
        end
      end
      object lblEventStatus: TFluiLabel
        Left = 18
        Top = 136
        Width = 546
        Height = 22
        Variant = lvMuted
        PrefixGlyph = lgInfo
        Caption = 'Altere o tema '#224' esquerda ou clique em links e blocos de c'#243'digo abaixo.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11182497
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
    end
    object pnlTypographyCard: TPanel
      Left = 16
      Top = 194
      Width = 584
      Height = 266
      BevelOuter = bvNone
      BorderStyle = bsSingle
      Color = clWhite
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 1
      object lblTypoTitle: TFluiLabel
        Left = 18
        Top = 12
        Width = 540
        Height = 24
        Variant = lvSubheading
        Caption = 'Hierarquia Tipogr'#225'fica Completa (Design-Time)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object lblExCaption: TFluiLabel
        Left = 18
        Top = 44
        Width = 300
        Height = 18
        Variant = lvCaption
        TextTransform = ltUpperCase
        Caption = 'lvCaption '#8226' Design System FLUI VCL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11182497
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object lblExHeading: TFluiLabel
        Left = 18
        Top = 64
        Width = 546
        Height = 32
        Variant = lvHeading
        Caption = 'T'#237'tulo Principal (lvHeading) com GDI+ ClearType'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -21
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object lblExSubheading: TFluiLabel
        Left = 18
        Top = 100
        Width = 546
        Height = 24
        Variant = lvSubheading
        Caption = 'Subt'#237'tulo de Se'#231#227'o (lvSubheading) '#8226' Alinhamento Preciso'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object lblExSubtitle: TFluiLabel
        Left = 18
        Top = 128
        Width = 546
        Height = 24
        Variant = lvSubtitle
        Caption = 'Texto de apoio secund'#225'rio (lvSubtitle) com contraste calibrado para Claro e Escuro.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 8024433
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object lblExBody: TFluiLabel
        Left = 18
        Top = 156
        Width = 546
        Height = 24
        Variant = lvBody
        Caption = 'Corpo de texto padr'#227'o (lvBody) '#8212' sem ret'#226'ngulo de fundo quebrado no Dark Mode.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object lblExMuted: TFluiLabel
        Left = 18
        Top = 184
        Width = 546
        Height = 22
        Variant = lvMuted
        PrefixGlyph = lgClock
        Caption = 'Atualizado h'#225' 2 minutos (lvMuted + lgClock)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11182497
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
      end
      object lblExGradient: TFluiLabel
        Left = 18
        Top = 216
        Width = 546
        Height = 34
        Variant = lvGradient
        PrefixGlyph = lgSparkles
        GlyphSize = 18
        Caption = 'Destaque com Gradiente Din'#226'mico (lvGradient)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -20
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
      end
    end
    object pnlSemanticCard: TPanel
      Left = 16
      Top = 472
      Width = 584
      Height = 304
      BevelOuter = bvNone
      BorderStyle = bsSingle
      Color = clWhite
      DoubleBuffered = True
      ParentBackground = False
      ParentDoubleBuffered = False
      TabOrder = 2
      object lblSemTitle: TFluiLabel
        Left = 18
        Top = 12
        Width = 540
        Height = 24
        Variant = lvSubheading
        Caption = 'Sem'#226'nticos, Badges, Glyphs Vetoriais, Link & C'#243'digo Clic'#225'vel'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -16
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object lblSemPrimary: TFluiLabel
        Left = 18
        Top = 48
        Width = 128
        Height = 24
        Variant = lvPrimary
        PrefixGlyph = lgTag
        Caption = 'lvPrimary'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object lblSemSuccess: TFluiLabel
        Left = 156
        Top = 48
        Width = 132
        Height = 24
        Variant = lvSuccess
        PrefixGlyph = lgCheck
        Caption = 'lvSuccess'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6919685
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object lblSemWarning: TFluiLabel
        Left = 298
        Top = 48
        Width = 132
        Height = 24
        Variant = lvWarning
        PrefixGlyph = lgWarning
        Caption = 'lvWarning'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 423897
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object lblSemDanger: TFluiLabel
        Left = 440
        Top = 48
        Width = 124
        Height = 24
        Variant = lvDanger
        PrefixGlyph = lgError
        Caption = 'lvDanger'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2500316
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object lblBadgeOnline: TFluiLabel
        Left = 18
        Top = 88
        Width = 122
        Height = 28
        Variant = lvBadge
        Alignment = taCenter
        BadgeColor = 6919685
        ShowStatusDot = True
        Caption = 'Online '#8226' 99.9%'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6919685
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
      end
      object lblBadgeWarn: TFluiLabel
        Left = 152
        Top = 88
        Width = 126
        Height = 28
        Variant = lvBadge
        Alignment = taCenter
        BadgeColor = 423897
        ShowStatusDot = True
        Caption = 'Em Revis'#227'o'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 423897
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
      end
      object lblBadgeErr: TFluiLabel
        Left = 290
        Top = 88
        Width = 126
        Height = 28
        Variant = lvBadge
        Alignment = taCenter
        BadgeColor = 2500316
        ShowStatusDot = True
        Caption = 'Erro Cr'#237'tico'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 2500316
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
      end
      object lblBadgeNew: TFluiLabel
        Left = 428
        Top = 88
        Width = 136
        Height = 28
        Variant = lvBadge
        Alignment = taCenter
        PrefixGlyph = lgSparkles
        GlyphSize = 12
        Caption = 'Theme Aware'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
      end
      object lblRequiredField: TFluiLabel
        Left = 18
        Top = 136
        Width = 260
        Height = 24
        Variant = lvBody
        PrefixGlyph = lgLock
        RequiredIndicator = True
        Caption = 'Senha de Acesso (Obrigat'#243'rio)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
      end
      object lblLinkDocs: TFluiLabel
        Left = 304
        Top = 136
        Width = 260
        Height = 24
        Variant = lvLink
        PrefixGlyph = lgLink
        AutoOpenURL = False
        URL = 'https://github.com/useflui'
        Caption = 'github.com/useflui (lvLink)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 15426341
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 10
        OnClick = InteractiveLabelClick
      end
      object lblCodeTitle: TFluiLabel
        Left = 18
        Top = 180
        Width = 340
        Height = 20
        Variant = lvMuted
        Caption = 'Clique no bloco de c'#243'digo abaixo para copiar (CopyOnClick = True):'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11182497
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 11
      end
      object lblCodeInstall: TFluiLabel
        Left = 18
        Top = 206
        Width = 546
        Height = 34
        Variant = lvCode
        CopyOnClick = True
        Rounding = 8
        Caption = 'FluiTheme1.Mode := ftmDark; // Todos os TFluiLabel atualizam juntos!'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 1775640
        Font.Height = -12
        Font.Name = 'Consolas'
        Font.Style = []
        ParentFont = False
        TabOrder = 12
        OnClick = InteractiveLabelClick
        OnCopied = LabelCopied
      end
      object lblFooterNote: TFluiLabel
        Left = 18
        Top = 254
        Width = 546
        Height = 34
        Variant = lvMuted
        WordWrap = True
        Caption = 'Todos os 14 labels acima est'#227'o posicionados em Design-Time no UFormDemo.dfm e reagem instantaneamente '#224' troca de tema Claro, Escuro ou Custom.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 11182497
        Font.Height = -11
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        TabOrder = 13
      end
    end
  end
end
