<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI Label 4D Logo" width="280">
</p>

<h1 align="center">FluiLabel4D</h1>

<p align="center">
  <strong>Componente tipográfico <code>TFluiLabel</code> para Delphi VCL com renderização GDI+ ClearType, 14 variantes semânticas (Heading, Subtitle, Muted, Badges, Link, Code e Gradient), 10 ícones vetoriais, ponto de status, copiar ao clicar e compatibilidade nativa automática com a mudança de tema do <code>FluiTheme4D</code>.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20ClearType-blue.svg" alt="GDI+ ClearType">
  <img src="https://img.shields.io/badge/Theme-FluiTheme4D%20Compatible-7C3AED.svg" alt="FluiTheme4D Compatible">
  <img src="https://img.shields.io/badge/Palette-FLUI-2563EB.svg" alt="Palette FLUI">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
</p>

---

## 📸 Demonstração

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração Interativa FluiLabel4D" width="850">
</p>

---

## 🌟 Destaques

- 🎨 **100% Compatível com `FluiTheme4D` (Zero Acoplamento):** Recebe automaticamente todos os 13 tokens de paleta (`ThemeIsDark`, `ThemeTextPrimary`, `ThemeTextSecondary`, `ThemeTextMuted`, `ThemePrimary`, `ThemePrimaryHover`, `ThemeSurface`, `ThemeSurfaceMuted`, `ThemeBorder`, `ThemeSuccess`, `ThemeWarning`, `ThemeDanger`, `ThemeFocusRing`) via RTTI e reage instantaneamente ao broadcast `WM_FLUI_THEME_CHANGED` (`WM_USER + 750`) em Modo Claro, Modo Escuro ou Customizado — sem adicionar nenhuma dependência entre pacotes.
- 🧊 **Transparência Real sem Retângulo Quebrado no Dark Mode:** Quando `Transparent = True`, pinta o fundo herdando dinamicamente a superfície real do container pai, eliminando artefatos visuais ao alternar temas em runtime ou Design-Time.
- 📐 **14 Variantes Tipográficas (`TFluiLabelVariant`):** `lvBody`, `lvHeading`, `lvSubheading`, `lvSubtitle`, `lvMuted`, `lvCaption`, `lvPrimary`, `lvSuccess`, `lvWarning`, `lvDanger`, `lvLink`, `lvBadge`, `lvCode` e `lvGradient`.
- ✨ **10 Ícones Vetoriais GDI+ (`TFluiLabelGlyph`):** `lgNone`, `lgInfo`, `lgCheck`, `lgWarning`, `lgError`, `lgSparkles`, `lgLink`, `lgLock`, `lgTag` e `lgClock`, renderizados com anti-aliasing vetorial em qualquer DPI.
- 🧩 **Recursos Interativos Prontos:**
  - `ShowStatusDot`: ponto indicador de status com cor semântica automática ou customizada.
  - `RequiredIndicator`: asterisco vermelho (`*`) para rótulos de campos obrigatórios.
  - `URL` + `AutoOpenURL` + `HoverUnderline`: link clicável com cursor mão e abertura via `ShellExecute`.
  - `CopyOnClick` + `OnCopied`: copia o texto para a área de transferência ao clicar com feedback visual temporário (`Copiado!`).
  - `TextTransform`: `ltNone`, `ltUpperCase`, `ltLowerCase` e `ltTitleCase`.
- 🎯 **Sobrescrita Opcional por Instância:** Propriedades de cor iniciam em `clNone` para seguir o tema automaticamente; basta informar qualquer cor específica (`TextColor`, `BadgeColor`, `BackgroundColor`, `BorderColor`, `GradientColorStart`, `GradientColorEnd`, `StatusDotColor`) ou chamar `ResetCustomColors` para voltar ao tema ativo.

---

## 📦 Instalação

1. Abra o Delphi IDE (compatível do Delphi XE ao Delphi 12 Athens).
2. Abra o pacote `FluiLabel4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito em `FluiLabel4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. O componente **`TFluiLabel`** será registrado na paleta de componentes sob a categoria **FLUI**.
5. Adicione a pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (Win32 / Win64), adicione `...\FluiLabel4D\src` ao campo **Library Path**.

---

## 📋 Propriedades, Variantes e Métodos

### ⚙️ Propriedades Publicadas

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Variant` | `TFluiLabelVariant` | `lvBody` | Variante tipográfica/visual (`lvBody`, `lvHeading`, `lvSubheading`, `lvSubtitle`, `lvMuted`, `lvCaption`, `lvPrimary`, `lvSuccess`, `lvWarning`, `lvDanger`, `lvLink`, `lvBadge`, `lvCode`, `lvGradient`). |
| `AutoTheme` | `Boolean` | `True` | Quando `True`, reage automaticamente às trocas de tema disparadas pelo `TFluiTheme`. |
| `Transparent` | `Boolean` | `True` | Pinta com a cor de superfície do controle pai (para variantes sem pílula/bloco). |
| `AutoSize` | `Boolean` | `False` | Ajusta automaticamente largura e altura conforme texto, ícone e padding. |
| `Alignment` | `TAlignment` | `taLeftJustify` | Alinhamento horizontal (`taLeftJustify`, `taCenter`, `taRightJustify`). |
| `VerticalAlignment` | `TVerticalAlignment` | `taVerticalCenter` | Alinhamento vertical (`taAlignTop`, `taVerticalCenter`, `taAlignBottom`). |
| `WordWrap` | `Boolean` | `False` | Habilita quebra automática de linha para textos longos. |
| `Ellipsis` | `Boolean` | `True` | Exibe reticências (`...`) quando o texto excede a largura (com `WordWrap = False`). |
| `TextTransform` | `TFluiLabelTransform` | `ltNone` | Transformação visual de caixa (`ltNone`, `ltUpperCase`, `ltLowerCase`, `ltTitleCase`). |
| `PrefixGlyph` | `TFluiLabelGlyph` | `lgNone` | Ícone vetorial GDI+ prefixado ao texto. |
| `GlyphSize` / `GlyphSpacing` | `Integer` | `14` / `6` | Tamanho do ícone vetorial e espaçamento até o texto em pixels. |
| `ShowStatusDot` | `Boolean` | `False` | Exibe um ponto circular de status antes do texto (ideal para badges). |
| `RequiredIndicator` | `Boolean` | `False` | Exibe o indicador vermelho `*` após o rótulo. |
| `Rounding` / `BorderWidth` | `Integer` / `Single` | `8` / `1.0` | Raio de curvatura e espessura de borda para variantes com superfície (`lvBadge`, `lvCode` ou `BackgroundColor`). |
| `PaddingX` / `PaddingY` | `Integer` | `10` / `4` | Espaçamento interno horizontal e vertical para badges e blocos de código. |
| `TextColor` / `BackgroundColor` / `BorderColor` / `BadgeColor` | `TColor` | `clNone` | Sobrescritas opcionais de cor (`clNone` utiliza os tokens do tema ativo). |
| `GradientColorStart` / `GradientColorEnd` | `TColor` | `clNone` | Cores inicial e final opcionais para a variante `lvGradient`. |
| `StatusDotColor` | `TColor` | `clNone` | Cor opcional do ponto de status (`clNone` segue a cor da variante/badge). |
| `URL` / `AutoOpenURL` / `HoverUnderline` | `string` / `Boolean` | `''` / `True` / `True` | Comportamento interativo de hyperlink (abre no navegador padrão ao clicar). |
| `CopyOnClick` | `Boolean` | `False` | Copia o `Caption` para o Clipboard ao clicar com feedback visual instantâneo. |

### ⚡ Métodos Públicos e Eventos

| Membro | Assinatura | Descrição |
| :--- | :--- | :--- |
| `ApplyThemePreset` | `procedure ApplyThemePreset(ADark: Boolean);` | Alterna manualmente os tokens internos entre Claro e Escuro mesmo sem `TFluiTheme` no formulário. |
| `ResetCustomColors` | `procedure ResetCustomColors;` | Restaura todas as cores customizadas para `clNone`, devolvendo controle total ao tema ativo. |
| `CopyTextToClipboard` | `procedure CopyTextToClipboard;` | Copia o texto atual para o Clipboard e dispara o feedback visual e `OnCopied`. |
| `OnCopied` | `TNotifyEvent` | Disparado após o texto ser copiado com sucesso para a área de transferência. |

---

## 💻 Exemplo de Integração com `FluiTheme4D`

Basta posicionar um `TFluiTheme` e seus `TFluiLabel` no formulário em **Design-Time**. Ao alternar o tema, todos os labels com `AutoTheme = True` atualizam automaticamente mantendo sua hierarquia visual (Heading, Subtitle, Muted, Badges, Code e Gradient):

```pascal
uses
  FluiTheme.Types, FluiTheme4D, FluiLabel4D;

procedure TFormPrincipal.BtnAlternarTemaClick(Sender: TObject);
begin
  // Todos os TFluiLabel do formulário atualizam instantaneamente!
  FluiTheme1.ToggleDarkMode;
end;

procedure TFormPrincipal.BtnUsarSemThemeClick(Sender: TObject);
begin
  // Também funciona de forma 100% autônoma (sem FluiTheme4D no projeto):
  FluiLabel1.ApplyThemePreset(True); // Modo Escuro
end;
```

---

## 🖥️ Projeto Demo

O projeto demonstrativo em [`demo/`](demo/) é **100% Design-Time** (todos os 14 `TFluiLabel` estão posicionados no `UFormDemo.dfm`) e autônomo:

- **Troca de Tema ao Vivo:** Botões **Claro**, **Escuro**, **Índigo** e **Esmeralda** + toggle de `AutoTheme` no card Hero.
- **Inspetor Interativo de Propriedades:** Seleção de todas as 14 variantes, `TextTransform`, `Caption`, `Alignment`, `PrefixGlyph`, `Rounding`, `ShowStatusDot`, `RequiredIndicator`, `Transparent`, `CopyOnClick`, `WordWrap`, `Enabled`, `HoverUnderline` e sobrescrita/reset de cores.
- **Showcase Completo:** Hierarquia tipográfica completa, cores semânticas, badges com `StatusDot`, rótulo obrigatório com ícone de cadeado, hyperlink interativo e bloco `lvCode` clicável com cópia automática.

### Compilação via Linha de Comando (Delphi 10.3 Rio)

```bat
call "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
brcc32 FluiLabel4D.rc
dcc32 -B -Q -H+ -W+ -N0build -LEbuild -LNbuild FluiLabel4D.dpk
brcc32 demo\DemoLabel.rc
dcc32 -B -Q -H+ -W+ -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoLabel.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível do Delphi XE ao Delphi 12 Athens (validado em Delphi 10.3 Rio `dcc32 -H+ -W+` com 0 erros, 0 warnings e 0 hints).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `Winapi.GDIPAPI`, `Winapi.GDIPOBJ` (zero dependências externas).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
