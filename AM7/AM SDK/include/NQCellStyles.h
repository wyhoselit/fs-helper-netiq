//-------------------------------------------------------------------------------
//
//  Copyright (c) 2004  NetIQ Corporation. All rights reserved.
//
//-------------------------------------------------------------------------------

#ifndef NQCellStyles_H_INCLUDED
#define NQCellStyles_H_INCLUDED

#include "NQPortableTypes.h"

//-------------------------------------------------------------------------------
//
// Constants to use for the "style" parameter of NQDetailTable::AddCell and
// NQDetailTableTransposed::AddCell.
//
// Multiple styles from different sections may be combined by concatenating the 
// strings.  For example, to have a cell with a red background and white letters, 
// you would concatenate cssColorWhite and cssBackgroundRed.
//
// Do not combine styles from the same section.  
//
//-------------------------------------------------------------------------------

//-------------------------------------------------------------------------------
//
// Font Families
//
//-------------------------------------------------------------------------------

static const _TCHAR * cssFontFamilyTimes              = _T("FONT-FAMILY: Times;");
static const _TCHAR * cssFontFamilyArial              = _T("FONT-FAMILY: Arial;");
static const _TCHAR * cssFontFamilyWestern            = _T("FONT-FAMILY: Western;");
static const _TCHAR * cssFontFamilyCourier            = _T("FONT-FAMILY: Courier;");
static const _TCHAR * cssFontFamilySymbols            = _T("FONT-FAMILY: Symbols;");
static const _TCHAR * cssFontFamilyCourierNew         = _T("FONT-FAMILY: Courier New;");
static const _TCHAR * cssFontFamilyTerminal           = _T("FONT-FAMILY: Terminal;");

//-------------------------------------------------------------------------------
//
// Font Styles
//
//-------------------------------------------------------------------------------

static const _TCHAR * cssFontStyleNormal              = _T("FONT-STYLE: normal;");
static const _TCHAR * cssFontStyleItalic              = _T("FONT-STYLE: italic;");
static const _TCHAR * cssFontStyleOblique             = _T("FONT-STYLE: oblique;");

//-------------------------------------------------------------------------------
//
// Font Variants
//
//-------------------------------------------------------------------------------

static const _TCHAR * cssFontVariantNormal            = _T("FONT-VARIANT: normal;");
static const _TCHAR * cssFontVariantSmallCaps         = _T("FONT-VARIANT: small-caps;");

//-------------------------------------------------------------------------------
//
// Foreground Colors
//
//-------------------------------------------------------------------------------

static const _TCHAR * cssColorRed                     = _T("COLOR: red;");
static const _TCHAR * cssColorGreen                   = _T("COLOR: green;");
static const _TCHAR * cssColorBlue                    = _T("COLOR: blue;");
static const _TCHAR * cssColorAqua                    = _T("COLOR: aqua;");
static const _TCHAR * cssColorBlack                   = _T("COLOR: black;");
static const _TCHAR * cssColorFuchsia                 = _T("COLOR: fuchsia;");
static const _TCHAR * cssColorGray                    = _T("COLOR: gray;");
static const _TCHAR * cssColorLime                    = _T("COLOR: lime;");
static const _TCHAR * cssColorMaroon                  = _T("COLOR: maroon;");
static const _TCHAR * cssColorNavy                    = _T("COLOR: navy;");
static const _TCHAR * cssColorOlive                   = _T("COLOR: olive;");
static const _TCHAR * cssColorPurple                  = _T("COLOR: purple;");
static const _TCHAR * cssColorSilver                  = _T("COLOR: silver;");
static const _TCHAR * cssColorTeal                    = _T("COLOR: teal;");
static const _TCHAR * cssColorWhite                   = _T("COLOR: white;");
static const _TCHAR * cssColorYellow                  = _T("COLOR: yellow;");

//-------------------------------------------------------------------------------
//
// Background Colors
//
//-------------------------------------------------------------------------------

static const _TCHAR * cssBackgroundRed                = _T("BACKGROUND: red;");
static const _TCHAR * cssBackgroundGreen              = _T("BACKGROUND: green;");
static const _TCHAR * cssBackgroundBlue               = _T("BACKGROUND: blue;");
static const _TCHAR * cssBackgroundAqua               = _T("BACKGROUND: aqua;");
static const _TCHAR * cssBackgroundBlack              = _T("BACKGROUND: black;");
static const _TCHAR * cssBackgroundFuchsia            = _T("BACKGROUND: fuchsia;");
static const _TCHAR * cssBackgroundGray               = _T("BACKGROUND: gray;");
static const _TCHAR * cssBackgroundLime               = _T("BACKGROUND: lime;");
static const _TCHAR * cssBackgroundMaroon             = _T("BACKGROUND: maroon;");
static const _TCHAR * cssBackgroundNavy               = _T("BACKGROUND: navy;");
static const _TCHAR * cssBackgroundOlive              = _T("BACKGROUND: olive;");
static const _TCHAR * cssBackgroundPurple             = _T("BACKGROUND: purple;");
static const _TCHAR * cssBackgroundSilver             = _T("BACKGROUND: silver;");
static const _TCHAR * cssBackgroundTeal               = _T("BACKGROUND: teal;");
static const _TCHAR * cssBackgroundWhite              = _T("BACKGROUND: white;");
static const _TCHAR * cssBackgroundYellow             = _T("BACKGROUND: yellow;");

//-------------------------------------------------------------------------------
//
// Font Weights
//
//-------------------------------------------------------------------------------

static const _TCHAR * cssFontWeightNormal             = _T("FONT-WEIGHT: normal;");
static const _TCHAR * cssFontWeightBold               = _T("FONT-WEIGHT: bold;");
static const _TCHAR * cssFontWeightLighter            = _T("FONT-WEIGHT: lighter;");

//-------------------------------------------------------------------------------
//
// Font Sizes
//
//-------------------------------------------------------------------------------

static const _TCHAR * cssFontSizeXXSmall              = _T("FONT-SIZE: xx-small;");
static const _TCHAR * cssFontSizeXSmall               = _T("FONT-SIZE: x-small;");
static const _TCHAR * cssFontSizeSmall                = _T("FONT-SIZE: small;");
static const _TCHAR * cssFontSizeMedium               = _T("FONT-SIZE: medium;");
static const _TCHAR * cssFontSizeLarge                = _T("FONT-SIZE: large;");
static const _TCHAR * cssFontSizeXLarge               = _T("FONT-SIZE: x-large;");
static const _TCHAR * cssFontSizeXXLarge              = _T("FONT-SIZE: xx-large;");
static const _TCHAR * cssFontSize10Percent            = _T("FONT-SIZE: 10%;");
static const _TCHAR * cssFontSize20Percent            = _T("FONT-SIZE: 20%;");
static const _TCHAR * cssFontSize30Percent            = _T("FONT-SIZE: 30%;");
static const _TCHAR * cssFontSize40Percent            = _T("FONT-SIZE: 40%;");
static const _TCHAR * cssFontSize50Percent            = _T("FONT-SIZE: 50%;");
static const _TCHAR * cssFontSize60Percent            = _T("FONT-SIZE: 60%;");
static const _TCHAR * cssFontSize70Percent            = _T("FONT-SIZE: 70%;");
static const _TCHAR * cssFontSize80Percent            = _T("FONT-SIZE: 80%;");
static const _TCHAR * cssFontSize90Percent            = _T("FONT-SIZE: 90%;");
static const _TCHAR * cssFontSize100Percent           = _T("FONT-SIZE: 100%;");
static const _TCHAR * cssFontSize150Percent           = _T("FONT-SIZE: 150%;");
static const _TCHAR * cssFontSize200Percent           = _T("FONT-SIZE: 200%;");
static const _TCHAR * cssFontSize250Percent           = _T("FONT-SIZE: 250%;");
static const _TCHAR * cssFontSize300Percent           = _T("FONT-SIZE: 300%;");
static const _TCHAR * cssFontSize6Point               = _T("FONT-SIZE: 6pt;");
static const _TCHAR * cssFontSize8Point               = _T("FONT-SIZE: 8pt;");
static const _TCHAR * cssFontSize10Point              = _T("FONT-SIZE: 10pt;");
static const _TCHAR * cssFontSize12Point              = _T("FONT-SIZE: 12pt;");
static const _TCHAR * cssFontSize14Point              = _T("FONT-SIZE: 14pt;");
static const _TCHAR * cssFontSize16Point              = _T("FONT-SIZE: 16pt;");
static const _TCHAR * cssFontSize18Point              = _T("FONT-SIZE: 18pt;");
static const _TCHAR * cssFontSize20Point              = _T("FONT-SIZE: 20pt;");
static const _TCHAR * cssFontSize22Point              = _T("FONT-SIZE: 22pt;");
static const _TCHAR * cssFontSize24Point              = _T("FONT-SIZE: 24pt;");
static const _TCHAR * cssFontSize26Point              = _T("FONT-SIZE: 26pt;");
static const _TCHAR * cssFontSize28Point              = _T("FONT-SIZE: 28pt;");
static const _TCHAR * cssFontSize30Point              = _T("FONT-SIZE: 30pt;");
static const _TCHAR * cssFontSize32Point              = _T("FONT-SIZE: 32pt;");

//-------------------------------------------------------------------------------
//
// Text Decorations
//
//-------------------------------------------------------------------------------

static const _TCHAR * cssTextDecorationNone           = _T("TEXT-DECORATION: none;");
static const _TCHAR * cssTextDecorationUnderLine      = _T("TEXT-DECORATION: underline;");
static const _TCHAR * cssTextDecorationOverLine       = _T("TEXT-DECORATION: overline;");
static const _TCHAR * cssTextDecorationLineThrough    = _T("TEXT-DECORATION: line-through;");


#endif /* NQCellStyles_H_INCLUDED */
