<#
.SYNOPSIS
    Strips non-standard properties from custom component objects in DFM files
    so that the LCL DFM reader does not show error dialogs at runtime.
#>
param(
    [string]$SourceDir
)

# Properties that are safe/standard (inherited from LCL base classes)
$standardProps = @(
    "Left","Top","Width","Height","Caption","Name","Tag","Color","Visible",
    "Enabled","TabOrder","TabStop","Align","Anchors","AutoSize","BiDiMode",
    "ParentBiDiMode","ParentFont","ParentColor","ParentShowHint","ShowHint",
    "Font","Cursor","Hint","PopupMenu","HelpContext","DragMode","DragCursor",
    "OnClick","OnDblClick","OnMouseDown","OnMouseUp","OnMouseMove",
    "OnKeyDown","OnKeyUp","OnKeyPress","OnEnter","OnExit","OnResize",
    "OnShow","OnHide","OnClose","OnCreate","OnDestroy","OnActivate",
    "OnDeactivate","OnPaint","OnCloseQuery","OnChange","OnSelect",
    "BorderStyle","Ctl3D","ParentCtl3D","BevelInner","BevelOuter","BevelKind",
    "Constraints","DesignSize","Action",
    # TEdit/TMemo specific
    "Text","MaxLength","ReadOnly","PasswordChar","CharCase","Lines",
    "ScrollBars","WordWrap","WantReturns","WantTabs",
    # TButton specific
    "ModalResult","Default","Cancel","Layout","Spacing","Margin",
    # TPanel specific
    "BevelWidth","BorderWidth","FullRepaint",
    # TGroupBox specific
    "Padding",
    # TCheckBox/TRadioButton specific
    "Checked","State","AllowGrayed","Alignment",
    # TListBox/TComboBox specific
    "Items","ItemIndex","Sorted","Style","DropDownCount","ItemHeight",
    # TImage specific
    "Picture","Stretch","Center","Proportional","Transparent",
    # TLabel specific
    "WordWrap","FocusControl","Transparent",
    # TDBGrid specific
    "DataSource","Columns","Options","TitleFont","FixedColor","ReadOnly",
    "FieldName","Expanded","BGColor","FixedBGColor","FocusedColor",
    "FontColor","SelectedColor","TitleFontColor",
    # TDBEdit/TDBLookupComboBox specific
    "DataField","KeyField","ListField","ListSource",
    # TPageControl/TTabControl specific
    "ActivePage","Pages","MultiLine","TabPosition","TabWidth","TabHeight",
    # TToolBar specific
    "ButtonHeight","ButtonWidth","Flat","Images","DisabledImages","HotImages",
    "List","ShowCaptions","Wrapable","DockSite","EdgeBorders","EdgeInner",
    "EdgeOuter","Transparent",
    # TStatusBar specific
    "Panels","SimplePanel","SimpleText","SizeGrip",
    # TProgressBar specific
    "Min","Max","Position","Step","Smooth",
    # TRadioGroup specific
    "ItemIndex","Columns",
    # TTimer/TDataSource specific
    "Interval","DataSet","AutoEdit",
    # TSplitter
    "MinSize","ResizeStyle",
    # TImageList
    "ShareImages","ImageList",
    # TSpeedButton specific
    "Glyph","NumGlyphs","Flat","GroupIndex","AllowAllUp",
    # TMainMenu/TPopupMenu specific
    "Images","AutoPopup",
    # TOpenDialog
    "Filter","FilterIndex","InitialDir","Title","DefaultExt","FileName",
    # ADO specific
    "ConnectionString","Connection","SQL","Parameters","Active","CommandText",
    "CommandType","CommandTimeout","CursorType","LockType","CursorLocation",
    "Prepared","ParamCheck","Provider","Mode",
    # Custom properties we've added to stubs that should work
    "UIStyle","BorderColor","FileTheme","RoundCorner","Stretch","Transparent",
    "UIStyleAutoUpdateSub","TitleBarCustom","TitleBarDrawAppIcon","ButtonType",
    "Version","MenuBarColor","MenuBarHeight",
    "ArrowColor","ButtonColor","ButtonBorderColor","ButtonDownColor",
    "FocusedRectMargin","MouseContinuouslyDownInterval","ResHandle",
    "LeftMargin","PanelColor","EnterColor",
    "CaptionFontColor","PopupMode","QuickMove","ShowButton",
    "SideBarColor","SideBarWidth","StayOn",
    "AnimateTime","AutoPosition","ClickHide","PositionX","PositionY","StayTime",
    "MessageText","AutoHide","AutoHideTime",
    "ColorBackground","ColorFrame","Collapsed","HandCursor",
    "PDJXPCollapsePanel","ExpandedHeight","BackColor","TextFont",
    "TextLeft","TextTop","IconLeft","IconTop","RoundValue",
    "CustomDateTimeFormat","DigitalOnly","Digital",
    "ImageIndex","ImageList","Bevel","GlyphCount",
    "ThemeFile","ClockType",
    "OnPop","OnClose"
)

# Custom component type prefixes to watch for
$customPrefixes = @("Tsui","TLMD","TPDJ","Tdx","TKs","TTe")

$totalStripped = 0
$dfmFiles = Get-ChildItem -Path $SourceDir -Filter "*.dfm" -Recurse

foreach ($dfm in $dfmFiles) {
    try {
        $raw = [System.IO.File]::ReadAllBytes($dfm.FullName)
        # Skip binary DFM files (start with 'TPF0')
        if ($raw.Length -ge 4 -and $raw[0] -eq 0x54 -and $raw[1] -eq 0x50 -and $raw[2] -eq 0x46 -and $raw[3] -eq 0x30) {
            continue
        }
        
        $lines = [System.IO.File]::ReadAllLines($dfm.FullName, [System.Text.Encoding]::GetEncoding(1256))
        $newLines = @()
        $stack = @()  # Track component type nesting
        $skipUntilEnd = $false
        $changed = $false
        $skipDepth = 0
        
        for ($i = 0; $i -lt $lines.Count; $i++) {
            $line = $lines[$i]
            $t = $line.Trim()
            
            if ($skipUntilEnd) {
                # Skipping a collection or sub-object block
                if ($t -eq "end>" -or ($t -match "^end$" -and $skipDepth -eq 0)) {
                    $skipUntilEnd = $false
                    $skipDepth = 0
                    continue
                }
                if ($t -eq "item" -or $t -match "= <$") { $skipDepth++ }
                if ($t -eq "end" -and $skipDepth -gt 0) { $skipDepth-- }
                continue
            }
            
            if ($t -match "^object\s+\w+:\s+(\w+)") {
                $stack += $Matches[1]
                $newLines += $line
            }
            elseif ($t -match "^end$") {
                if ($stack.Count -gt 0) {
                    $stack = if ($stack.Count -gt 1) { $stack[0..($stack.Count-2)] } else { @() }
                }
                $newLines += $line
            }
            elseif ($t -match "^(\w+)\s*=\s*(.*)$" -and $stack.Count -gt 0) {
                $propName = $Matches[1]
                $propVal = $Matches[2]
                $currentType = $stack[-1]
                $isCustom = $false
                foreach ($prefix in $customPrefixes) {
                    if ($currentType.StartsWith($prefix)) { $isCustom = $true; break }
                }
                
                if ($isCustom -and $standardProps -notcontains $propName) {
                    # Strip this property
                    $changed = $true
                    $totalStripped++
                    
                    # Check if it's a collection or multi-line value
                    if ($propVal -match "^<$") {
                        $skipUntilEnd = $true
                        $skipDepth = 0
                    }
                    elseif ($propVal -match "^\{$" -or $propVal -eq "(") {
                        # Multi-line binary data or string list - skip until closing
                        for ($j = $i + 1; $j -lt $lines.Count; $j++) {
                            $nextLine = $lines[$j].Trim()
                            if ($nextLine -match "\}$" -or $nextLine -eq ")") {
                                $i = $j
                                break
                            }
                        }
                    }
                    continue
                }
                else {
                    $newLines += $line
                    # Handle multi-line values (binary data, string lists)
                    if ($propVal -match "^\{$" -or $propVal -eq "(" -or $propVal -match "^<$") {
                        for ($j = $i + 1; $j -lt $lines.Count; $j++) {
                            $nextLine = $lines[$j].Trim()
                            $newLines += $lines[$j]
                            if ($propVal -match "^\{" -and $nextLine -match "\}$") { $i = $j; break }
                            if ($propVal -eq "(" -and $nextLine -eq ")") { $i = $j; break }
                            if ($propVal -match "^<$" -and $nextLine -eq "end>") { $i = $j; break }
                        }
                    }
                }
            }
            else {
                $newLines += $line
            }
        }
        
        if ($changed) {
            $content = [string]::Join("`r`n", $newLines)
            [System.IO.File]::WriteAllText($dfm.FullName, $content, [System.Text.Encoding]::GetEncoding(1256))
        }
    }
    catch {
        # Skip files that cannot be processed
    }
}

Write-Host "Stripped $totalStripped non-standard properties from DFM files"
